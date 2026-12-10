import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cat_image.dart';

class CatApi {
  static const String baseUrl =
      'https://api.thecatapi.com/v1/images/search';

  Future<List<CatImage>> getCats() async {
    final response = await http.get(
      Uri.parse('$baseUrl?limit=10'),
    );

    print('Статус: ${response.statusCode}');
    print(response.body);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => CatImage.fromJson(json))
          .toList();
    } else {
      throw Exception('Ошибка загрузки изображений');
    }
  }
}