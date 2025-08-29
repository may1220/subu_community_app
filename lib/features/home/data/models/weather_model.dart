import 'package:vshop/features/home/domain/entities/weather_entitiy.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required String? currentLocation,
    required num? temperature,
    required String? mainWeather,
    required String? description,
    required String? iconString,
  }) : super(
            currentLocation: currentLocation,
            temperature: temperature,
            mainWeather: mainWeather,
            description: description,
            iconString: iconString);

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      currentLocation: json['name'],
      temperature: json['main'] == null
          ? null
          : json['main']['temp'] == null
              ? null
              : (json['main']['temp'] as num),
      mainWeather: json['weather'] == null
          ? null
          : (json['weather'] as List)
              .map<String?>((data) {
                return data['main'] == null ? null : (data['main'] as String);
              })
              .toList()
              .first,
      description: json['weather'] == null
          ? null
          : (json['weather'] as List)
              .map<String?>((data) {
                return data['description'] == null
                    ? null
                    : (data['description'] as String);
              })
              .toList()
              .first,
      iconString: json['weather'] == null
          ? null
          : (json['weather'] as List)
              .map<String?>((data) {
                return data['icon'] == null ? null : (data['icon'] as String);
              })
              .toList()
              .first,
    );
  }
}
