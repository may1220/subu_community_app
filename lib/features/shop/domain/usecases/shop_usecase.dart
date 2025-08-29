import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'package:vshop/features/shop/domain/repositories/shop_repository.dart';

@LazySingleton()
class GetShopListUsecase {
  final ShopRepository repository;

  GetShopListUsecase(this.repository);
  Future<Either<Failure, ShopList>> call({String? searchTerm}) {
    return repository.getShopList(searchTerm);
  }
}
