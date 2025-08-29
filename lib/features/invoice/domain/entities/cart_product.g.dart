// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_CartProduct _$$_CartProductFromJson(Map<String, dynamic> json) =>
    _$_CartProduct(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      categoryId: json['categoryId'] as String,
      categoryEnName: json['categoryEnName'] as String,
      categoryMMName: json['categoryMMName'] as String,
      unitPrice: json['unitPrice'] as int,
      qty: json['qty'] as int,
      totalPrice: json['totalPrice'] as int,
    );

Map<String, dynamic> _$$_CartProductToJson(_$_CartProduct instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'categoryId': instance.categoryId,
      'categoryEnName': instance.categoryEnName,
      'categoryMMName': instance.categoryMMName,
      'unitPrice': instance.unitPrice,
      'qty': instance.qty,
      'totalPrice': instance.totalPrice,
    };
