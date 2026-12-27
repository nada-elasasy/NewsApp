import 'package:flutter/material.dart';
import 'package:news_app/model/category_model.dart';
import 'package:news_app/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  static const List<CategoryModel> categories = [
    CategoryModel('business'),
    CategoryModel('entertainment'),
    CategoryModel('general'),
    CategoryModel('health'),
    CategoryModel('science'),
    CategoryModel('sports'),
    CategoryModel('technology'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) =>
            CategoryCard(category: categories[index]),
      ),
    );
  }
}
