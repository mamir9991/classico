


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'view/article_view.dart';

class WikipediaApp extends StatelessWidget{
  const WikipediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ArticleView());
  }
}