

import 'package:classico/weather_app/view/pages/home_page.dart';
import 'package:classico/weather_app/view_model/providers/weather_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WeatherApp extends StatefulWidget {

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {

  MaterialColor appColor = Colors.blue;

  void updateTheme(MaterialColor color){
    setState(() {
      appColor = color;
      print( "fetchWeather() updated color received $appColor" );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch:  appColor,///Provider.of<WeatherProvider>(context).weatherData == null ?  Colors.blue : Provider.of<WeatherProvider>(context).weatherData!.getThemeColor()  ,
      ),
      home: HomePage(onThemeChanged: (mMaterialColor ) {  updateTheme(mMaterialColor); },),
    );
  }
}


