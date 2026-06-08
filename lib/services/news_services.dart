import 'package:dio/dio.dart';
import 'package:fake_news/models/news_model.dart';

class NewsServices {
  final Dio dio = Dio();

  String baseUrl = 'https://fakenews.squirro.com/news/sport';

  Future<NewsModel> getNews(String query) async {
    final response = await dio.get(baseUrl);
    final newsModel = NewsModel.fromJson(response.data);

    final keyword = query.trim().toLowerCase();
    if (keyword.isEmpty) {
      return NewsModel(news: [], count: 0, next: newsModel.next, eof: newsModel.eof);
    }

    final filteredNews = newsModel.news
            ?.where(
              (item) =>
                  (item.headline ?? '').toLowerCase().contains(keyword),
            )
            .toList() ??
        [];

    return NewsModel(
      news: filteredNews,
      count: filteredNews.length,
      next: newsModel.next,
      eof: newsModel.eof,
    );
  }
}
