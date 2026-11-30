import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/features/home/news/cubit/news_states.dart';

@injectable
class NewsViewModelCubit extends Cubit<NewsStates> {
  NewsRepository newsRepository;

  NewsViewModelCubit({required this.newsRepository})
    : super(NewsLoadingState());

  void getNewsBySourceId(String sourceId) async {
    try {
      emit(NewsLoadingState());

      var response = await newsRepository.getNewsBySourceId(sourceId);

      if (response.status == 'error') {
        emit(NewsErrorState(errorMessage: response.message!));
        return;
      }

      if (response.status == 'ok') {
        emit(NewsSuccessState(response.articles));
      }
    } catch (e) {
      emit(NewsErrorState(errorMessage: e.toString()));
    }
  }
}
