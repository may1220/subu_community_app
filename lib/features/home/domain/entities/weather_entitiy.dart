import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final num? temperature;
  final String? currentLocation;
  final String? mainWeather;
  final String? description;
  final String? iconString;
  @override
  List<Object?> get props =>
      [temperature, mainWeather, currentLocation, description, iconString];

  const WeatherEntity(
      {this.temperature,
      this.currentLocation,
      this.mainWeather,
      this.description,
      this.iconString});
}
