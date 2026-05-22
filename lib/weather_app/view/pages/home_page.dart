import 'package:classico/weather_app/data/services/weather_service.dart';
import 'package:classico/weather_app/view/pages/search_page.dart';
import 'package:classico/weather_app/view_model/weather_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/weather_model.dart';
import '../../view_model/providers/weather_provider.dart';



class HomePage extends StatefulWidget {
  HomePage({Key? key, required this.onThemeChanged}) : super(key: key);

  final Function(MaterialColor) onThemeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final WeatherViewModel weatherViewModel = WeatherViewModel(WeatherService());
  String? mCityName;

  void updateUi(String cityName) async {
    mCityName = cityName;
    await weatherViewModel.fetchWeather(cityName: cityName);
    final color = weatherViewModel.weatherData!.getThemeColor();

    widget.onThemeChanged(color);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Weather App'),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SearchPage(
                          updateUi: (cityName) {
                            updateUi(cityName);
                          },
                        ),
                  ),
                );
              },

              icon: const Icon(Icons.search),
            ),
          ],
        ),
        body: Center(
          child: ListenableBuilder(
              listenable: weatherViewModel,
              builder: (context,_){
                return _buildBody(weatherViewModel,mCityName);
              }),
        )
    );
  }
}


Widget _buildBody(WeatherViewModel viewModel,String? mCityName) {
  if (viewModel.isLoading) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  if (viewModel.errorMessage != null) {
    return Center(
      child: Text(viewModel.errorMessage!),
    );
  }

  if (viewModel.weatherData == null) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [

          Text(
            'there is no weather 😔 start',
            style: TextStyle(fontSize: 30),
          ),

          Text(
            'searching now 🔍',
            style: TextStyle(fontSize: 30),
          ),
        ],
      ),
    );
  }

  final weather = viewModel.weatherData!;

  return Container(

    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          weather.getThemeColor(),
          weather.getThemeColor()[300]!,
          weather.getThemeColor()[100]!,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),

    child: Column(

      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        const Spacer(flex: 3),

        Text(
          mCityName??"",
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          'updated at : ${weather.date.hour}:${weather.date.minute}',
          style: const TextStyle(fontSize: 22),
        ),

        const Spacer(),

        Row(

          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [

            Image.asset(weather.getImage()),

            Text(
              weather.temp.toInt().toString(),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            Column(
              children: [

                Text(
                  'maxTemp : ${weather.maxTemp.toInt()}',
                ),

                Text(
                  'minTemp : ${weather.minTemp.toInt()}',
                ),
              ],
            ),
          ],
        ),

        const Spacer(),

        Text(
          weather.weatherStateName,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const Spacer(flex: 5),
      ],
    ),
  );
}
