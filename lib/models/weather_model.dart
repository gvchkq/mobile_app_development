class WeatherModel {
  final String city;
  final String description;
  final double temp;
  final double windKmh;
  final String windDir;
  final DateTime time;

  WeatherModel({
    required this.city,
    required this.description,
    required this.temp,
    required this.windKmh,
    required this.windDir,
    required this.time,
  });

  double get windMs => windKmh / 3.6;

  factory WeatherModel.fromApi(String city, Map<String, dynamic> json) {
    return WeatherModel(
      city: city,
      description: json['WeatherText'] as String,
      temp: (json['Temperature']['Metric']['Value'] as num).toDouble(),
      windKmh: (json['Wind']['Speed']['Metric']['Value'] as num).toDouble(),
      windDir: json['Wind']['Direction']['Localized'] as String,
      time: DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'city': city,
      'description': description,
      'temp': temp,
      'windKmh': windKmh,
      'windDir': windDir,
      'time': time.toIso8601String(),
    };
  }

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    return WeatherModel(
      city: map['city'] as String,
      description: map['description'] as String,
      temp: (map['temp'] as num).toDouble(),
      windKmh: (map['windKmh'] as num).toDouble(),
      windDir: map['windDir'] as String,
      time: DateTime.parse(map['time'] as String),
    );
  }
}
