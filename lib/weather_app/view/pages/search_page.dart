import 'package:classico/weather_app/data/models/weather_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/providers/weather_provider.dart';
import '../../data/services/weather_service.dart';


class SearchPage extends StatelessWidget {
  SearchPage({required this.updateUi});

  String? cityName;
  //VoidCallback? updateUi;
  final Function(String) updateUi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search a City'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onChanged: (data) { cityName = data;},
            onSubmitted: (data){
              print("onSubmit $data");
              updateUi(data);
              Navigator.pop(context);
              },


            /*onSubmitted: (data) async {
              cityName = data;

              WeatherService service = WeatherService();

              WeatherModel? weather = await service.getWeather(cityName: cityName!);

              Provider
                  .of<WeatherProvider>(context, listen: false)
                  .weatherData = weather;

              Provider
                  .of<WeatherProvider>(context, listen: false)
                  .cityName = cityName;

              Navigator.pop(context);
            },*/
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              label: Text('search'),
                suffix: GestureDetector(onTap: (){
                  print("onTap $cityName");
                  updateUi(cityName!);
                  Navigator.pop(context);
                },
                /* suffixIcon: GestureDetector(onTap: () async {
                WeatherService service = WeatherService();
                WeatherModel? weather =
                await service.getWeather(cityName: cityName!);

                Provider
                    .of<WeatherProvider>(context, listen: false)
                    .weatherData = weather;

                Provider
                    .of<WeatherProvider>(context, listen: false)
                    .cityName = cityName;

                Navigator.pop(context);*/
              //},
                  child: Icon(Icons.search)),
              border: OutlineInputBorder(),
              hintText: 'Enter a city',
            ),
          ),
        ),
      ),
    );
  }
}

