import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/features/profile/data/datasources/profile_datasource.dart';
import 'package:vshop/features/profile/domain/entities/static_page_entity.dart';

import 'package:vshop/core/error/failure.dart';

import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/utils/helper/network_connection.dart';
import '../../../../injection/injection_container.dart';
import '../../domain/repositories/profile_repository.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRespositoryImpl implements ProfileRepository {
  final ProfileDatasource profileDatasource;

  ProfileRespositoryImpl(this.profileDatasource);
  @override
  Future<Either<Failure, StaticPageEntity>> getStaticPageData(
      String name) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request
        var result = await profileDatasource.getStaticPageData(name);
        var staticEntity = StaticPageEntity.fromModel(result);
        return Right(staticEntity);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
