

import 'package:classico/toku_app_8/screens/home_page.dart';
import 'package:flutter/material.dart';



class TokuApp extends StatelessWidget{
  const TokuApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:TokuHomePage() ,
    );
  }
}