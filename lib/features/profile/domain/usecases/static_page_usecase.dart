import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/profile/domain/entities/static_page_entity.dart';
import 'package:vshop/features/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class StaticPageUsecase implements ParamUsecase<StaticPageEntity, String> {
  final ProfileRepository repository;

  StaticPageUsecase(this.repository);
  @override
  Future<Either<Failure, StaticPageEntity>> call(String param) {
    return repository.getStaticPageData(param);
  }
}
