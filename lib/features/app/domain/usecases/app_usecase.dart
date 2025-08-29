import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';
import 'package:vshop/features/app/domain/repositories/app_repository.dart';

@LazySingleton()
class AppUsecase implements Usecase<VersionUpdate> {
  final AppRepository repository;

  AppUsecase(this.repository);
  @override
  Future<Either<Failure, VersionUpdate>> call() {
    return repository.getVersionStatus();
  }
}
