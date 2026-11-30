import 'package:news_app/model/news_response.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponse> getNewsBySourceId(String sourceId);

  Future<NewsResponse> searchNews({
    required String query,
    int page = 1,
    int pageSize = 20,
  });

  void cancelSearch();
}
