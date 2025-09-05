import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/app/data/datasources/app_datasource.dart';
import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/app/data/models/version_update_model.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';
import 'package:vshop/features/app/domain/repositories/app_repository.dart';

@LazySingleton(as: AppRepository)
class AppRepositoryImpl implements AppRepository {
  final AppDatasource datasource;

  AppRepositoryImpl(this.datasource);
  @override
  Future<Either<Failure, VersionUpdate>> getVersionStatus() async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      print(" connected: ************* $connected");
      if (connected) {
        VersionUpdateModel versionUpdateModel =
            await datasource.getVersionStatus();

        AppDataModel appDataModel = Platform.isAndroid
            ? versionUpdateModel.payload.data.android!
            : versionUpdateModel.payload.data.ios!;
        PackageInfo info = await PackageInfo.fromPlatform();
        bool showDialog = appDataModel.buildNumber > int.parse(info.buildNumber)
            ? true
            : false;
        VersionUpdate versionUpdate =
            Mapper.versionFromModel(appDataModel, showDialog);

        return Right(versionUpdate);
      } else {
        debugPrint("no internet #####################");
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on SocketException catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }
}
