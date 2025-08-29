import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/utils/helper/network_connection.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/preference_utils.dart';
import 'package:vshop/features/home/data/datasources/dashboard_datasource.dart';
import 'package:vshop/features/home/data/mapper/dashboard_mapper.dart';
import 'package:vshop/features/home/data/models/dashboard_model.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/home/domain/repositories/dashboard_repository.dart';

@LazySingleton(as: DashboardRepository)
class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardDatasource dashboardDatasource;
  var box = Hive.box<AuthResponse>("login_user");

  DashboardRepositoryImpl(this.dashboardDatasource);
  @override
  Future<Either<Failure, DashboardEntity>> getDashboardData() async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';
        DashboardModel model =
            await dashboardDatasource.getDashboardData(committeeId);
        DashboardMapper mapper = DashboardMapper();
        DashboardEntity response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }
}
