import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/flavors.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/features/home/data/models/weather_model.dart';
import 'package:vshop/features/home/data/models/weather_request_model.dart';

abstract class WeatherDatasource {
  Future<WeatherModel> getWeather(WeatherRequestModel weatherRequestModel);
}

@LazySingleton(as: WeatherDatasource)
class WeatherDatasourceImpl implements WeatherDatasource {
  WeatherDatasourceImpl();
  @override
  Future<WeatherModel> getWeather(
      WeatherRequestModel weatherRequestModel) async {
    var apiService = getIt<ApiService>(param1: F.weatherApiUrl);
    return await apiService.getWeather(F.weatherAppId, weatherRequestModel.lat,
        weatherRequestModel.lon, "metric");
  }
}
