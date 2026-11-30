import 'package:injectable/injectable.dart';
import 'package:news_app/data/repository/news/data_source/remote/news_remote_data_source.dart';

import '../../../../../model/news_response.dart';
import '../news_repository.dart';

@Injectable(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource newsRemoteDataSource;

  NewsRepositoryImpl({required this.newsRemoteDataSource});

  @override
  Future<NewsResponse> getNewsBySourceId(String sourceId) {
    return newsRemoteDataSource.getNewsBySourceId(sourceId);
  }

  @override
  Future<NewsResponse> searchNews({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) {
    return newsRemoteDataSource.searchNews(
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  void cancelSearch() {
    newsRemoteDataSource.cancelSearch();
  }
}
