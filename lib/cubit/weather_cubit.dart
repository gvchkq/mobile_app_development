import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/history_storage.dart';
import '../services/weather_service.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherService _service;
  final HistoryStorage _storage;

  WeatherCubit(this._service, this._storage)
    : super(WeatherState(history: _storage.load()));

  Future<void> loadWeather(String city) async {
    emit(WeatherState(
      loading: true,
      weather: state.weather,
      history: state.history,
    ));
    try {
      final weather = await _service.getWeather(city);
      await _storage.add(weather);
      emit(WeatherState(weather: weather, history: _storage.load()));
    } catch (e) {
      emit(WeatherState(
        error: e.toString().replaceFirst('Exception: ', ''),
        weather: state.weather,
        history: state.history,
      ));
    }
  }

  Future<void> clearHistory() async {
    await _storage.clear();
    emit(WeatherState(weather: state.weather, history: const []));
  }
}