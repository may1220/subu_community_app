// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopModel _$ShopModelFromJson(Map<String, dynamic> json) => ShopModel(
      id: json['id'] as String?,
      mmShopName: json['nameMM'] as String?,
      enShopName: json['nameEM'] as String?,
      address: json['address'] as String?,
      profileUrl: json['profileUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      profilePreSign: json['profilePreSign'] as String?,
      bannerPreSign: json['bannerPreSign'] as String?,
      phoneNumber: json['phoneNumber'] as List<dynamic>?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$ShopModelToJson(ShopModel instance) => <String, dynamic>{
      'id': instance.id,
      'nameMM': instance.mmShopName,
      'nameEM': instance.enShopName,
      'address': instance.address,
      'profileUrl': instance.profileUrl,
      'bannerUrl': instance.bannerUrl,
      'profilePreSign': instance.profilePreSign,
      'bannerPreSign': instance.bannerPreSign,
      'phoneNumber': instance.phoneNumber,
      'isActive': instance.isActive,
    };

TownshipModel _$TownshipModelFromJson(Map<String, dynamic> json) =>
    TownshipModel(
      id: json['_id'] as String?,
      mmTownshipName: json['townshipNameMM'] as String?,
      enTownshipName: json['townshipNameEN'] as String?,
      shops: (json['shops'] as List<dynamic>?)
          ?.map((e) => ShopModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TownshipModelToJson(TownshipModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'townshipNameMM': instance.mmTownshipName,
      'townshipNameEN': instance.enTownshipName,
      'shops': instance.shops,
    };

ShopListPayloadModel _$ShopListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    ShopListPayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => TownshipModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopListPayloadModelToJson(
        ShopListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

ShopsListModel _$ShopsListModelFromJson(Map<String, dynamic> json) =>
    ShopsListModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : ShopListPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopsListModelToJson(ShopsListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
