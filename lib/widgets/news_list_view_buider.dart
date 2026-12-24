import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/model/article_model.dart';
import 'package:news_app_ui_setup/services/news_service.dart';
import 'package:news_app_ui_setup/widgets/news_list_veiw.dart';
import 'package:flutter/foundation.dart';

class NewsListVeiwBuilder extends StatefulWidget {
  const NewsListVeiwBuilder({super.key, required this.category});
  final String category;

  @override
  State<NewsListVeiwBuilder> createState() => _NewsListVeiwBuilderState();
}

class _NewsListVeiwBuilderState extends State<NewsListVeiwBuilder> {
  late Future<List<ArticleModel>> future;

  Future<List<ArticleModel>> load() =>
      NewsService(Dio()).gettopheadlines(category: widget.category);
  @override
  void initState() {
    super.initState();
    debugPrint('KEY length: ${NewsService.apiKey.length}');
    future = load();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          debugPrint('News error: ${snapshot.error}');
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load news. Check your connection.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        future = load();
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        return NewsListVeiw(articles: snapshot.data ?? []);
      },
    );
  }
}
