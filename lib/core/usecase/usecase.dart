import 'package:dartz/dartz.dart';

import '../error/failure.dart';

mixin ParamUsecase<Type, Param> {
  Future<Either<Failure, Type>> call(Param param);
}

mixin Usecase<Type> {
  Future<Either<Failure, Type>> call();
}
