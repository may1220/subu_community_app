import 'package:json_annotation/json_annotation.dart';

part 'shop_list.g.dart';

@JsonSerializable()
class Shop {
  final String? id;
  final String? mmShopName;
  final String? enShopName;
  final String? address;
  final String? profileUrl;
  final String? bannerUrl;
  final List<dynamic>? phoneNumber;
  final bool? isActive;

  Shop(
      {this.id,
      this.mmShopName,
      this.enShopName,
      this.address,
      this.profileUrl,
      this.bannerUrl,
      this.phoneNumber,
      this.isActive});

  factory Shop.fromJson(Map<String, dynamic> json) => _$ShopFromJson(json);
  Map<String, dynamic> toJson() => _$ShopToJson(this);
}

@JsonSerializable()
class Township {
  final String? id;
  final String? mmTownshipName;
  final String? enTownshipName;
  final List<Shop>? shops;

  factory Township.fromJson(Map<String, dynamic> json) =>
      _$TownshipFromJson(json);

  Township({this.id, this.mmTownshipName, this.enTownshipName, this.shops});
  Map<String, dynamic> toJson() => _$TownshipToJson(this);
}

@JsonSerializable()
class ShopList {
  final List<Township>? township;

  factory ShopList.fromJson(Map<String, dynamic> json) =>
      _$ShopListFromJson(json);

  ShopList({this.township});

  Map<String, dynamic> toJson() => _$ShopListToJson(this);
}
