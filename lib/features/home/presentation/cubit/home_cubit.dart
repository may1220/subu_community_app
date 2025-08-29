import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';
import 'package:vshop/features/home/domain/usecases/dashboard_usecase.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

@lazySingleton
class HomeCubit extends Cubit<HomeState> {
  final GetDashboardData dashboardDataUsecase;
  HomeCubit(this.dashboardDataUsecase) : super(const HomeState.initial());
  void setInit() {
    emit(const HomeState.initial());
  }

  Future<void> getInitialData() async {
    state.maybeMap(
        initial: (value) {
          getDashboardData();
        },
        error: (value) {
          getDashboardData();
        },
        orElse: () {});
  }

  Future<void> getDashboardData() async {
    emit(const HomeState.loading());
    var result = await dashboardDataUsecase.call();
    result.fold(
        (failure) => emit(HomeState.error(failure: failure)),
        (dashboardEntity) =>
            emit(HomeState.success(dashboardEntity: dashboardEntity)));
  }
}
