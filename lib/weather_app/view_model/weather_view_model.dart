import 'dart:ffi';

import 'package:flutter/cupertino.dart';

import '../data/models/weather_model.dart';
import '../data/services/weather_service.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherService service;

  String? cityName;
  WeatherModel? weatherData;

  bool isLoading = false;
  String? errorMessage;

  WeatherViewModel(this.service);

  Future<void> fetchWeather({required String cityName}) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      print("fetchWeather() 1");
      WeatherModel? weather = await service.getWeather(cityName: cityName);
      weatherData = weather;
      print("response $weather");
      print("fetchWeather() 2 $weather");
      notifyListeners();
    } catch (ex) {
      errorMessage = ex.toString();
      print("execption $ex");
      print("fetchWeather() 3 $ex");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
