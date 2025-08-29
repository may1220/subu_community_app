// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Shop _$ShopFromJson(Map<String, dynamic> json) => Shop(
      id: json['id'] as String?,
      mmShopName: json['mmShopName'] as String?,
      enShopName: json['enShopName'] as String?,
      address: json['address'] as String?,
      profileUrl: json['profileUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      phoneNumber: json['phoneNumber'] as List<dynamic>?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$ShopToJson(Shop instance) => <String, dynamic>{
      'id': instance.id,
      'mmShopName': instance.mmShopName,
      'enShopName': instance.enShopName,
      'address': instance.address,
      'profileUrl': instance.profileUrl,
      'bannerUrl': instance.bannerUrl,
      'phoneNumber': instance.phoneNumber,
      'isActive': instance.isActive,
    };

Township _$TownshipFromJson(Map<String, dynamic> json) => Township(
      id: json['id'] as String?,
      mmTownshipName: json['mmTownshipName'] as String?,
      enTownshipName: json['enTownshipName'] as String?,
      shops: (json['shops'] as List<dynamic>?)
          ?.map((e) => Shop.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TownshipToJson(Township instance) => <String, dynamic>{
      'id': instance.id,
      'mmTownshipName': instance.mmTownshipName,
      'enTownshipName': instance.enTownshipName,
      'shops': instance.shops,
    };

ShopList _$ShopListFromJson(Map<String, dynamic> json) => ShopList(
      township: (json['township'] as List<dynamic>?)
          ?.map((e) => Township.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShopListToJson(ShopList instance) => <String, dynamic>{
      'township': instance.township,
    };
