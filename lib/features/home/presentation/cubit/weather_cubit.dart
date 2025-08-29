import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/home/data/models/weather_request_model.dart';
import 'package:vshop/features/home/domain/entities/weather_entitiy.dart';
import 'package:vshop/features/home/domain/usecases/weather_usecase.dart';
import 'package:vshop/core/utils/access_function.dart';
part 'weather_state.dart';

@injectable
class WeatherCubit extends Cubit<WeatherState> {
  GetCurrentWeather getCurrentWeather;
  WeatherCubit(this.getCurrentWeather) : super(WeatherInitial());

  void getWeather() async {
    emit(WeatherLoading());

    Position currentLocation = await determinePosition();
    final result = await getCurrentWeather.execute(
        requestModel: WeatherRequestModel(
            lat: '${currentLocation.latitude}',
            lon: '${currentLocation.longitude}'));
    result.fold((l) => emit(WeatherError(l)), (r) => emit(WeatherLoaded(r)));
  }
}
