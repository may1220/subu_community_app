import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/list_request_model.dart';
import '../entities/order_detail.dart';
import '../entities/order_list.dart';

abstract class OrderRepository {
  Future<Either<Failure, OrderResponseEntity>> getOrdersList(
      {required status, ListRequestModel? listRequestModel});
  Future<Either<Failure, OrderDetailEntity>> getOrderDetail(
      {String? status,
      required String settlementId,
      ListRequestModel? listRequestModel});
}
