import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/features/invoice/domain/entities/order_detail.dart';

import '../../../../core/error/failure.dart';
import '../entities/list_request_model.dart';
import '../entities/order_list.dart';
import '../repositories/order_repository.dart';

@LazySingleton()
class GetOrders {
  final OrderRepository repository;

  GetOrders({required this.repository});
  Future<Either<Failure, OrderResponseEntity>> call(
      String param, ListRequestModel? listRequestModel) {
    return repository.getOrdersList(
        status: param, listRequestModel: listRequestModel);
  }
}

@LazySingleton()
class GetOrderDetail {
  final OrderRepository repository;

  GetOrderDetail({required this.repository});
  Future<Either<Failure, OrderDetailEntity>> call(
      {required String settlementId,
      String? stauts,
      ListRequestModel? listRequestModel}) {
    return repository.getOrderDetail(
        status: stauts,
        settlementId: settlementId,
        listRequestModel: listRequestModel);
  }
}
