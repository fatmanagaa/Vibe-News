import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/features/search/cubit/search_states.dart';
import '../../../../model/news_response.dart';

@injectable
class SearchCubit extends Cubit<SearchStates> {
  final NewsRepository newsRepository;

  Timer? _debounceTimer;
  int _searchSessionId = 0;
  String _currentQuery = '';
  int _currentPage = 1;
  final int _pageSize = 20;
  bool _hasReachedMax = false;
  bool _isLoadingMore = false;
  final List<News> _articles = [];

  SearchCubit({required this.newsRepository}) : super(SearchInitialState());

  void onQueryChanged(String query) {
    _debounceTimer?.cancel();

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      resetSearch();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _startNewSearch(trimmed);
    });
  }

  void _startNewSearch(String query) async {
    _searchSessionId++;
    final currentSession = _searchSessionId;

    _currentQuery = query;
    _currentPage = 1;
    _hasReachedMax = false;
    _isLoadingMore = false;
    _articles.clear();

    emit(SearchLoadingState());

    try {
      final response = await newsRepository.searchNews(
        query: query,
        page: _currentPage,
        pageSize: _pageSize,
      );

      // Discard response if a newer search was initiated
      if (currentSession != _searchSessionId) return;

      final articles = response.articles ?? [];
      final totalResults = response.totalResults ?? 0;

      if (articles.isEmpty) {
        emit(SearchEmptyState());
      } else {
        _articles.addAll(articles);
        _hasReachedMax = _articles.length >= totalResults || articles.length < _pageSize;
        emit(SearchSuccessState(
          newsList: List.unmodifiable(_articles),
          hasReachedMax: _hasReachedMax,
        ));
      }
    } catch (e) {
      if (currentSession != _searchSessionId) return;
      if (e is http.ClientException) return; // Cancelled cleanly

      emit(SearchErrorState(errorMessage: e.toString()));
    }
  }

  void loadMore() async {
    if (_isLoadingMore || _hasReachedMax || _currentQuery.isEmpty) return;

    final currentState = state;
    if (currentState is! SearchSuccessState) return;

    _isLoadingMore = true;
    emit(currentState.copyWith(isLoadingMore: true));

    final currentSession = _searchSessionId;
    final nextPage = _currentPage + 1;

    try {
      final response = await newsRepository.searchNews(
        query: _currentQuery,
        page: nextPage,
        pageSize: _pageSize,
      );

      if (currentSession != _searchSessionId) return;

      final newArticles = response.articles ?? [];
      final totalResults = response.totalResults ?? 0;

      _currentPage = nextPage;
      _articles.addAll(newArticles);
      _hasReachedMax = _articles.length >= totalResults || newArticles.length < _pageSize;
      _isLoadingMore = false;

      emit(SearchSuccessState(
        newsList: List.unmodifiable(_articles),
        hasReachedMax: _hasReachedMax,
        isLoadingMore: false,
      ));
    } catch (e) {
      if (currentSession != _searchSessionId) return;
      _isLoadingMore = false;
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  void resetSearch() {
    _debounceTimer?.cancel();
    _searchSessionId++;
    newsRepository.cancelSearch();
    _currentQuery = '';
    _currentPage = 1;
    _hasReachedMax = false;
    _isLoadingMore = false;
    _articles.clear();
    emit(SearchInitialState());
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    newsRepository.cancelSearch();
    return super.close();
  }
}
