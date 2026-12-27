import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/model/article_model.dart';

void main() {
  test('ArticleModel reads the NewsAPI fields', () {
    final article = ArticleModel.fromJson({
      'title': 'Title',
      'description': 'Description',
      'urlToImage': null,
      'url': 'https://example.com',
    });

    expect(article.title, 'Title');
    expect(article.subtitle, 'Description');
    expect(article.image, isNull);
    expect(article.url, 'https://example.com');
  });
}
