import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'committee_model.g.dart';

@JsonSerializable()
class CommitteeModel extends Equatable {
  @JsonKey(name: '_id')
  final String? id;

  @JsonKey(name: 'code')
  final String? code;

  @JsonKey(name: 'username')
  final String? userName;

  @JsonKey(name: 'mm_village_name')
  final String? mmVillageName;
  @JsonKey(name: 'en_village_name')
  final String? enVillageName;
  @JsonKey(name: 'device_id')
  final String? deviceId;

  @JsonKey(name: 'lost_rate_percent')
  final double? lostRatePercent;
  @JsonKey(name: 'is_first_login')
  final bool? isFirstLogin;
  @JsonKey(name: 'is_active')
  final bool? isActive;
  @JsonKey(name: 'office_id')
  final String? officeId;
  @JsonKey(name: 'region_id')
  final String? regionId;
  @JsonKey(name: 'township_id')
  final String? townShipId;
  @JsonKey(name: 'village_tract_id')
  final String? villageTractId;

  const CommitteeModel(
      {required this.id,
      required this.code,
      required this.userName,
      required this.mmVillageName,
      required this.enVillageName,
      required this.deviceId,
      required this.lostRatePercent,
      required this.isFirstLogin,
      required this.isActive,
      required this.officeId,
      required this.regionId,
      required this.townShipId,
      required this.villageTractId});

  factory CommitteeModel.fromJson(Map<String, dynamic> json) =>
      _$CommitteeModelFromJson(json);

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CommitteeModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        code,
        userName,
        mmVillageName,
        enVillageName,
        deviceId,
        lostRatePercent,
        isActive,
        isFirstLogin,
        officeId,
        regionId,
        townShipId,
        villageTractId
      ];
}

@JsonSerializable()
class AmountObject {
  @JsonKey(name: 'total')
  final int? total;

  factory AmountObject.fromJson(Map<String, dynamic> json) =>
      _$AmountObjectFromJson(json);

  AmountObject({
    this.total,
  });

  Map<String, dynamic> toJson() => _$AmountObjectToJson(this);
}
