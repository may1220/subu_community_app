import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/shop/data/datasources/shop_datasource.dart';
import 'package:vshop/features/shop/data/mapper/shop_mapper.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/shop/domain/repositories/shop_repository.dart';

@LazySingleton(as: ShopRepository)
class ShopRepositoryImpl implements ShopRepository {
  final ShopDatasource shopDatasource;

  ShopRepositoryImpl(this.shopDatasource);
  @override
  Future<Either<Failure, ShopList>> getShopList(String? searchTerm) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      debugPrint('$connected');
      if (connected) {
        var result = await shopDatasource.getShopList(searchTerm);
        ShopList response = ShopListMapper().mapToDomain(result);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
