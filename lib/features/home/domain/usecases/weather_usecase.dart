import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/features/home/data/models/weather_request_model.dart';
import 'package:vshop/features/home/domain/entities/weather_entitiy.dart';
import 'package:vshop/features/home/domain/repositories/weather_repository.dart';

import '../../../../core/error/failure.dart';

@LazySingleton()
class GetCurrentWeather {
  final WeatherRepository repository;
  GetCurrentWeather(this.repository);
  Future<Either<Failure, WeatherEntity>> execute(
      {required WeatherRequestModel requestModel}) async {
    return await repository.getWeather(requestModel);
  }
}
