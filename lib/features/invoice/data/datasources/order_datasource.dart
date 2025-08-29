import 'package:injectable/injectable.dart';
import 'package:vshop/features/invoice/data/models/order_list_model.dart';

import '../../../../core/network/api_service.dart';
import '../../domain/entities/list_request_model.dart';
import '../models/order_detail_model.dart';

abstract class OrderDataSource {
  Future<OrderResponseModel> getOrderList(String userId,
      {required String status, ListRequestModel? listRequestModel});
  Future<OrderDetailResponseModel> getOrderDetail(
      {String? status,
      required String settlementId,
      ListRequestModel? listRequestModel});
}

@LazySingleton(as: OrderDataSource)
class OrderDataSourceImpl implements OrderDataSource {
  final ApiService apiService;

  OrderDataSourceImpl({required this.apiService});
  @override
  Future<OrderResponseModel> getOrderList(String userId,
      {required String status, ListRequestModel? listRequestModel}) {
    return apiService.getOrders(
        shopId: userId,
        status: status,
        pageNo: listRequestModel?.pageNo,
        pageSize: listRequestModel?.pageSize,
        searchTerm: listRequestModel?.searchTerm);
  }

  @override
  Future<OrderDetailResponseModel> getOrderDetail(
      {String? status,
      required String settlementId,
      ListRequestModel? listRequestModel}) {
    return apiService.getOrderDetail(
        status: status,
        settlementId: settlementId,
        pageNo: listRequestModel?.pageNo,
        pageSize: listRequestModel?.pageSize,
        searchTerm: listRequestModel?.searchTerm);
  }
}
