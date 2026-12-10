import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService{
  static const String _apiKey = 'тут был мой апи ключ';
  static const String _host = 'dataservice.accuweather.com';

  Future<WeatherModel> getWeather(String city) async {
    final searchUri = Uri.https(_host, '/locations/v1/cities/search', {
      'apikey': _apiKey,
      'q': city,
      'language': 'ru',
    });
    final searchResponse = await http.get(searchUri);
    if (searchResponse.statusCode != 200) {
      throw Exception('Ошибка поиска города: ${searchResponse.statusCode}');
    }
    final cities = jsonDecode(utf8.decode(searchResponse.bodyBytes)) as List;
    if (cities.isEmpty) {
      throw Exception('Город не найден');
    }
    final cityKey = cities[0]['Key'] as String;
    final cityName = cities[0]['LocalizedName'] as String;

    final weatherUri = Uri.https(_host, '/currentconditions/v1/$cityKey', {
      'apikey': _apiKey,
      'language': 'ru',
      'details': 'true',
    });

    final weatherResponse = await http.get(weatherUri);
    if (weatherResponse.statusCode != 200) {
      throw Exception('Ошибка получения погоды: ${weatherResponse.statusCode}');
    }
    final data = jsonDecode(utf8.decode(weatherResponse.bodyBytes)) as List;
    return WeatherModel.fromApi(cityName, data[0] as Map<String, dynamic>);
  }
}