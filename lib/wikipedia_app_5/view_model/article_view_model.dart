


import 'dart:io';

import 'package:classico/wikipedia_app_5/data/models/summary.dart';
import 'package:flutter/cupertino.dart';

import '../data/models/article_model.dart';

class ArticleViewModel extends ChangeNotifier {
  final ArticleModel model;
  Summary? summary;
  Exception? error;
  bool isLoading = false;

  ArticleViewModel(this.model) {
    fetchArticle();
  }

  Future<void> fetchArticle() async {
    isLoading = true;
    notifyListeners();
    try {
      summary = await model.getRandomArticleSummary();
      print('Article loaded: ${summary!.titles?.normalized}'); // Temporary
      error = null; // Clear any previous errors.
    } on HttpException catch (e) {
      print('Error loading article: ${e.message}'); // Temporary
      error = e;
      summary = null;
    }
    isLoading = false;
    notifyListeners();
  }

}

