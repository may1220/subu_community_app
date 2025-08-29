import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';

abstract class ShopRepository {
  Future<Either<Failure, ShopList>> getShopList(String? searchTerm);
}
