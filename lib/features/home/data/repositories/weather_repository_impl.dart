import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/features/home/data/datasources/weather_datasource.dart';
import 'package:vshop/features/home/domain/entities/weather_entitiy.dart';
import 'package:vshop/features/home/data/models/weather_request_model.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/home/domain/repositories/weather_repository.dart';

@LazySingleton(as: WeatherRepository)
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherDatasource weatherDatasource;

  WeatherRepositoryImpl(this.weatherDatasource);
  @override
  Future<Either<Failure, WeatherEntity>> getWeather(
      WeatherRequestModel weatherRequestModel) async {
    try {
      final _r = await weatherDatasource.getWeather(weatherRequestModel);
      return Right(_r);
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
