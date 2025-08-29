import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';

part 'shop_list_model.g.dart';

@JsonSerializable()
class ShopModel {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'nameMM')
  final String? mmShopName;
  @JsonKey(name: 'nameEM')
  final String? enShopName;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'profileUrl')
  final String? profileUrl;
  @JsonKey(name: 'bannerUrl')
  final String? bannerUrl;
  @JsonKey(name: 'profilePreSign')
  final String? profilePreSign;
  @JsonKey(name: 'bannerPreSign')
  final String? bannerPreSign;
  @JsonKey(name: 'phoneNumber')
  final List<dynamic>? phoneNumber;
  @JsonKey(name: 'isActive')
  final bool? isActive;

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  ShopModel(
      {this.id,
      this.mmShopName,
      this.enShopName,
      this.address,
      this.profileUrl,
      this.bannerUrl,
      this.profilePreSign,
      this.bannerPreSign,
      this.phoneNumber,
      this.isActive});

  Map<String, dynamic> toJson() => _$ShopModelToJson(this);
}

@JsonSerializable()
class TownshipModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'townshipNameMM')
  final String? mmTownshipName;
  @JsonKey(name: 'townshipNameEN')
  final String? enTownshipName;
  @JsonKey(name: 'shops')
  final List<ShopModel>? shops;
  TownshipModel(
      {this.id, this.mmTownshipName, this.enTownshipName, this.shops});

  factory TownshipModel.fromJson(Map<String, dynamic> json) =>
      _$TownshipModelFromJson(json);

  Map<String, dynamic> toJson() => _$TownshipModelToJson(this);
}

@JsonSerializable()
class ShopListPayloadModel {
  @JsonKey(name: 'data')
  final List<TownshipModel> data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  ShopListPayloadModel({required this.data, required this.metadata});

  factory ShopListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$ShopListPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShopListPayloadModelToJson(this);
}

@JsonSerializable()
class ShopsListModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final ShopListPayloadModel? payload;

  ShopsListModel(this.status, this.statusCode, this.errors, this.payload);

  factory ShopsListModel.fromJson(Map<String, dynamic> json) =>
      _$ShopsListModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShopsListModelToJson(this);
}
