import 'package:vshop/features/app/domain/entities/metadata.dart';

class OrderEntity {
  final String? id;
  final String? orderId;
  final String? committeeId;
  final String? villageMmName;

  final String? villageEnName;
  final String? orderedDate;
  final int? totalAmount;

  OrderEntity(
      {required this.id,
      required this.committeeId,
      required this.orderId,
      required this.villageMmName,
      required this.villageEnName,
      required this.orderedDate,
      required this.totalAmount});
}

class OrderResponseEntity {
  final List<OrderEntity> orderList;
  final Metadata? metadata;

  OrderResponseEntity({required this.orderList, required this.metadata});
}
