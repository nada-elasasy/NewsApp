import 'package:dio/dio.dart';
import 'package:news_app/model/article_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);

  static const String apiKey = String.fromEnvironment('NEWS_API_KEY');

  Future<List<ArticleModel>> gettopheadlines({required String category}) async {
    final response = await dio.get(
      'https://newsapi.org/v2/top-headlines',
      queryParameters: {
        'apiKey': apiKey,
        'country': 'us',
        'category': category,
      },
    );
    final List<dynamic> articles = response.data['articles'];
    return articles.map((a) => ArticleModel.fromJson(a))
        .where((a) => a.title != '[Removed]')
        .toList();
  }
}
