import 'package:flutter/cupertino.dart';

import '../../data/models/weather_model.dart';


@Deprecated("use @weather_view_model instated of provider")
class WeatherProvider extends ChangeNotifier {
  WeatherModel? _weatherData;
  String? cityName;

  set weatherData(WeatherModel? weather) {
    _weatherData = weather;
    notifyListeners();
  }

  WeatherModel? get weatherData => _weatherData;
}
