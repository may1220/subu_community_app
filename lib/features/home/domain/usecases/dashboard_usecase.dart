import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';
import 'package:vshop/features/home/domain/repositories/dashboard_repository.dart';

@LazySingleton()
class GetDashboardData implements Usecase<DashboardEntity> {
  final DashboardRepository repository;

  GetDashboardData(this.repository);
  @override
  Future<Either<Failure, DashboardEntity>> call() {
    return repository.getDashboardData();
  }
}
