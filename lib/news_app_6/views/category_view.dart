import 'package:classico/news_app_6/widgets/news_list_view_builder.dart' show NewsListViewBuilder;
import 'package:flutter/material.dart';


class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});

  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          NewsListViewBuilder(
            category: category,
          ),
        ],
      ),
    );
  }
}
