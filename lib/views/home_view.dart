import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather/main.dart';
import 'package:weather/widgets/no_weather.dart';
import 'package:weather/widgets/weather_info.dart';

import 'search_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        MaterialColor themeColor = Colors.blue; // default

        if (state is WeatherLoadedState) {
          themeColor = getThemeColor(state.weatherModel.weatherCondition);
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: themeColor,
            title: const Text(
              'Weather App',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => SearchView()));
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
          body: Builder(
            builder: (context) {
              if (state is WeatherInitialState) {
                return const NoWeather();
              } else if (state is WeatherLoadedState) {
                return WeatherInfo(weatherModel: state.weatherModel);
              } else {
                return const Center(child: Text('Oops, there was an error'));
              }
            },
          ),
        );
      },
    );
  }
}
