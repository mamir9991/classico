


import 'package:classico/store_app_7/screens/cards_page.dart';
import 'package:classico/store_app_7/screens/home_page.dart';
import 'package:classico/store_app_7/screens/update_product_page.dart';
import 'package:flutter/material.dart';

class StoreApp extends StatelessWidget{
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        HomePage.id : (context) => HomePage(),
        UpdateProductPage.id : (context) => UpdateProductPage(),
        CardPage.id : (context) => CardPage(),
      },
      initialRoute: HomePage.id,
    );
  }

}