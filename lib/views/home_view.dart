import 'package:flutter/material.dart';
import 'package:news_app/widgets/categories_list_view.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text.rich(
          TextSpan(
            text: 'News',
            children: [
              TextSpan(text: 'Cloud', style: TextStyle(color: Colors.orange)),
            ],
          ),
        ),
      ),
      body: const NewsListViewBuilder(
        category: 'general',
        header: CategoriesListView(),
      ),
    );
  }
}
