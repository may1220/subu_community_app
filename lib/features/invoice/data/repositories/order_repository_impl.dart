import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/helper/network_connection.dart';
import '../../../../injection/injection_container.dart';
import '../../../app/data/mapper/mapper.dart';
import '../../../auth/domain/entities/auth_response.dart';
import '../../domain/entities/list_request_model.dart';
import '../../domain/entities/order_detail.dart';
import '../../domain/entities/order_list.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_datasource.dart';
import '../models/order_list_model.dart';

@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  final OrderDataSource dataSource;

  OrderRepositoryImpl({required this.dataSource});

  var box = Hive.box<AuthResponse>("login_user");

  @override
  Future<Either<Failure, OrderResponseEntity>> getOrdersList(
      {required status, ListRequestModel? listRequestModel}) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String shopId = box.get('auth_user')?.userId ?? '';

        OrderResponseModel response = await dataSource.getOrderList(shopId,
            status: status, listRequestModel: listRequestModel);
        List<OrderEntity>? list = response.payload?.data;

        OrderResponseEntity orderResponse = OrderResponseEntity(
            orderList: list!,
            metadata: Mapper.metadataFromModel(response.payload!.metadata!));
        return Right(orderResponse);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, OrderDetailEntity>> getOrderDetail(
      {String? status,
      required String settlementId,
      ListRequestModel? listRequestModel}) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        var response = await dataSource.getOrderDetail(
            status: status,
            settlementId: settlementId,
            listRequestModel: listRequestModel);
        OrderDetailEntity? orderDetailEntity = response.payload?.data;

        return Right(orderDetailEntity!);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
