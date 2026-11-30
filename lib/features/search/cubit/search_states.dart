import '../../../../model/news_response.dart';

abstract class SearchStates {}

class SearchInitialState extends SearchStates {}

class SearchLoadingState extends SearchStates {}

class SearchSuccessState extends SearchStates {
  final List<News> newsList;
  final bool hasReachedMax;
  final bool isLoadingMore;

  SearchSuccessState({
    required this.newsList,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  SearchSuccessState copyWith({
    List<News>? newsList,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return SearchSuccessState(
      newsList: newsList ?? this.newsList,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class SearchEmptyState extends SearchStates {}

class SearchErrorState extends SearchStates {
  final String errorMessage;

  SearchErrorState({required this.errorMessage});
}
