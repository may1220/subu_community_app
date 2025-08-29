import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/home/data/models/weather_request_model.dart';
import 'package:vshop/features/home/domain/entities/weather_entitiy.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherEntity>> getWeather(
      WeatherRequestModel weatherRequestModel);
}
