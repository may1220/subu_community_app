import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/profile/domain/entities/static_page_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, StaticPageEntity>> getStaticPageData(String name);
}
