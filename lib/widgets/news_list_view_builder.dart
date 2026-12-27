import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/model/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/news_list_view.dart';

/// Scrollable news list with loading, error, empty and refresh states.
class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({super.key, required this.category, this.header});

  final String category;
  final Widget? header;

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  late Future<List<ArticleModel>> _future = _load();

  Future<List<ArticleModel>> _load() =>
      NewsService(Dio()).gettopheadlines(category: widget.category);

  Future<void> _refresh() async {
    final next = _load();
    setState(() => _future = next);
    try {
      await next;
    } catch (_) {
      // The FutureBuilder shows the error.
    }
  }

  Widget _message(String text) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _refresh, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: FutureBuilder<List<ArticleModel>>(
        future: _future,
        builder: (context, snapshot) {
          final Widget content;
          if (snapshot.connectionState == ConnectionState.waiting) {
            content = const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            );
          } else if (snapshot.hasError) {
            content = _message('Could not load news. Check your connection.');
          } else if (snapshot.data!.isEmpty) {
            content = _message('No articles right now.');
          } else {
            content = NewsListView(articles: snapshot.data!);
          }
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (widget.header != null)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 16),
                  sliver: SliverToBoxAdapter(child: widget.header),
                ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: content,
              ),
            ],
          );
        },
      ),
    );
  }
}
