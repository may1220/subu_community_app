import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';

abstract class AppRepository {
  Future<Either<Failure, VersionUpdate>> getVersionStatus();
}
