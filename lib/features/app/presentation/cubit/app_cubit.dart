import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';
import 'package:vshop/features/app/domain/usecases/app_usecase.dart';

part 'app_state.dart';

@injectable
class AppCubit extends Cubit<AppState> {
  AppUsecase appUsecase;

  AppCubit(this.appUsecase)
      : super(const AppState(status: AppStateStatus.initial));
  Future<void> appStart() async {
    if (kIsWeb) {
      //version check is not for web
      emit(const AppState(status: AppStateStatus.error));
    } else {
      emit(const AppState(status: AppStateStatus.loading));

      var appUpdateResult = await appUsecase.call();
      appUpdateResult.fold((failure) {
        emit(AppState(status: AppStateStatus.error, failure: failure));
      }, (versionUpdate) {
        if (versionUpdate.showDialog) {
          emit(AppState(
              status: AppStateStatus.showUpdate, versionUpdate: versionUpdate));
        } else {
          emit(const AppState(status: AppStateStatus.noUpdate));
        }
      });
    }
  }
}
