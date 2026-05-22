import 'package:classico/news_app_6/models/category_model.dart' show CategoryModel;
import 'package:flutter/material.dart';


import 'category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
  });

  final List<CategoryModel> categories = const [
    CategoryModel(
      image: 'assets/news_app/business.avif',
      categoryName: 'Business',
    ),
    CategoryModel(
      image: 'assets/news_app/entertaiment.avif',
      categoryName: 'Entertainment',
    ),
    CategoryModel(
      image: 'assets/news_app/health.avif',
      categoryName: 'Health',
    ),
    CategoryModel(
      image: 'assets/news_app/science.avif',
      categoryName: 'Science',
    ),
    CategoryModel(
      image: 'assets/news_app/technology.jpeg',
      categoryName: 'Technology',
    ),
    CategoryModel(
      image: 'assets/news_app/sports.avif',
      categoryName: 'Sports',
    ),
    CategoryModel(
      image: 'assets/news_app/general.avif',
      categoryName: 'General',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(
              category: categories[index],
            );
          }),
    );
  }
}
