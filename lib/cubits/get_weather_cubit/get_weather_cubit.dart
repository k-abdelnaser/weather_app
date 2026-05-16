import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';
import 'package:weather/views/search_view.dart';
import 'package:dio/dio.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialState());
  WeatherModel? weatherModel;
  getWeather({required String cityName}) async {
    try {
      WeatherModel weatherModel = await WeatherService(
        dio: Dio(),
      ).getWeather(cityName: cityName);
      emit(WeatherLoadedState(weatherModel: weatherModel));
    } on Exception catch (e) {
      emit(WeatherFailureState());
    }
  }
}
