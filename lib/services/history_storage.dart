import 'package:hive/hive.dart';
import '../models/weather_model.dart';

class HistoryStorage {
  final Box _box = Hive.box('weather_history');

  List<WeatherModel> load() {
    return _box.values
    .map((e) => WeatherModel.fromMap(Map<String, dynamic>.from(e as Map)))
    .toList()
    .reversed
    .toList();
  }

  Future<void> add(WeatherModel weather) async {
    await _box.add(weather.toMap());
  }

  Future<void> clear() async {
    await _box.clear();
  }
}