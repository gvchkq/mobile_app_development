import '../models/weather_model.dart';

class WeatherState {
  final bool loading;
  final WeatherModel? weather;
  final String? error;
  final List<WeatherModel> history;

  const WeatherState({
    this.loading = false,
    this.weather,
    this.error,
    this.history = const [],
  });
}
