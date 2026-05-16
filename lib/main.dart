import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather/views/home_view.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          MaterialColor themeColor = Colors.blue;

          if (state is WeatherLoadedState) {
            themeColor = getThemeColor(state.weatherModel.weatherCondition);
          }

          return MaterialApp(
            theme: ThemeData(
              primarySwatch: themeColor,
            ),
            debugShowCheckedModeBanner: false,
            home: HomeView(),
          );
        },
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }

  final normalized = condition.toLowerCase();

  // SUNNY / CLEAR
  if (normalized.contains('sunny') || normalized.contains('clear')) {
    return Colors.orange;
  }

  // PARTLY CLOUDY / CLOUDY / OVERCAST
  if (normalized.contains('cloud')) {
    return Colors.blueGrey;
  }

  // MIST / FOG / FREEZING FOG
  if (normalized.contains('mist') || normalized.contains('fog')) {
    return Colors.grey;
  }

  // RAIN (light, moderate, heavy, freezing rain)
  if (normalized.contains('rain') ||
      normalized.contains('drizzle') ||
      normalized.contains('shower')) {
    return Colors.blue;
  }

  // SNOW / SLEET / ICE PELLETS
  if (normalized.contains('snow') ||
      normalized.contains('sleet') ||
      normalized.contains('ice pellets')) {
    return Colors.lightBlue;
  }

  // THUNDER
  if (normalized.contains('thunder')) {
    return Colors.deepPurple;
  }

  // DEFAULT
  return Colors.teal;
}
