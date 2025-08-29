import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
import 'package:vshop/features/members/data/models/models.dart';
part 'member_profile_model.g.dart';

@JsonSerializable()
class MemberProfileModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel? errors;
  @JsonKey(name: 'payload')
  final MemberProfilePayloadModel? payload;
  MemberProfileModel(this.status, this.statusCode, this.errors, this.payload);

  factory MemberProfileModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfileModelToJson(this);
}

@JsonSerializable()
class MemberProfilePayloadModel {
  @JsonKey(name: 'data')
  final MemberProfileDataModel data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  MemberProfilePayloadModel({required this.data, required this.metadata});

  factory MemberProfilePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfilePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfilePayloadModelToJson(this);
}

@JsonSerializable()
class MemberProfileDataModel {
  @JsonKey(name: 'member_detail')
  final MemberProfileDetailModel memberDetail;
  @JsonKey(name: 'member_financial')
  final MemberProfileFinancialModel? memberFinancial;
  factory MemberProfileDataModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileDataModelFromJson(json);

  MemberProfileDataModel({required this.memberDetail, this.memberFinancial});
  Map<String, dynamic> toJson() => _$MemberProfileDataModelToJson(this);
}

@JsonSerializable()
class MemberProfileDetailModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmName;
  @JsonKey(name: 'nrc_no')
  final String? nrcNo;
  @JsonKey(name: 'farm_type')
  final FarmTypeModel? farmType;
  @JsonKey(name: 'crop_type')
  final CropTypeModel? cropType;
  @JsonKey(name: 'own_no_of_acre')
  final dynamic? ownNoOfArca;
  @JsonKey(name: 'rent_no_of_acre')
  final dynamic? rentNoOfArca;
  @JsonKey(name: 'phone_no')
  final String? phoneNo;
  @JsonKey(name: 'gender')
  final String? gender;
  @JsonKey(name: 'is_disabled')
  final bool? isDisabled;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  @JsonKey(name: 'profile_img_path')
  final String? profileImgPath;
  @JsonKey(name: 'coin_amount')
  final int? coinAmount;
  @JsonKey(name: 'created_by')
  final String? createdBy;
  @JsonKey(name: 'updated_by')
  final String? updatedBy;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'member_type')
  final String? memberType;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'position')
  final PositionModel? position;
  @JsonKey(name: 'committee')
  final CommitteeModel? committee;
  @JsonKey(name: 'region')
  final RegionModel? region;
  @JsonKey(name: 'township')
  final TownshipModel? township;
  @JsonKey(name: 'village_tract')
  final VillageTractModel? villageTract;
  @JsonKey(name: 'village')
  final VillageModel? village;
  @JsonKey(name: 'profileUrl')
  final String? profileUrl;
  @JsonKey(name: 'father_name')
  final String? fatherName;
  factory MemberProfileDetailModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileDetailModelFromJson(json);

  MemberProfileDetailModel(
      {required this.ownNoOfArca,
      required this.rentNoOfArca,
      required this.createdBy,
      required this.updatedBy,
      required this.updatedAt,
      required this.committee,
      required this.region,
      required this.township,
      required this.villageTract,
      required this.id,
      required this.memberId,
      required this.mmName,
      this.village,
      required this.nrcNo,
      required this.farmType,
      required this.cropType,
      required this.createdAt,
      required this.phoneNo,
      this.gender,
      this.memberType,
      this.isDisabled,
      this.dateOfBirth,
      required this.profileImgPath,
      required this.status,
      required this.coinAmount,
      required this.position,
      this.profileUrl,
      this.fatherName});
  Map<String, dynamic> toJson() => _$MemberProfileDetailModelToJson(this);
}

@JsonSerializable()
class RegionModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  RegionModel(this.id, this.mmName, this.enName, this.code);

  factory RegionModel.fromJson(Map<String, dynamic> json) =>
      _$RegionModelFromJson(json);
  Map<String, dynamic> toJson() => _$RegionModelToJson(this);
}

@JsonSerializable()
class TownshipModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'region_id')
  final String? regionId;
  TownshipModel(this.id, this.mmName, this.enName, this.code, this.regionId);

  factory TownshipModel.fromJson(Map<String, dynamic> json) =>
      _$TownshipModelFromJson(json);
  Map<String, dynamic> toJson() => _$TownshipModelToJson(this);
}

@JsonSerializable()
class VillageTractModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'region_id')
  final String? regionId;
  @JsonKey(name: 'township_id')
  final String? townshipId;
  VillageTractModel(this.id, this.mmName, this.enName, this.code, this.regionId,
      this.townshipId);

  factory VillageTractModel.fromJson(Map<String, dynamic> json) =>
      _$VillageTractModelFromJson(json);
  Map<String, dynamic> toJson() => _$VillageTractModelToJson(this);
}

@JsonSerializable()
class VillageModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'mimu_code')
  final String? code;
  @JsonKey(name: 'region_id')
  final String? regionId;
  @JsonKey(name: 'township_id')
  final String? townshipId;
  @JsonKey(name: 'village_tract_id')
  final String? villageTractId;
  VillageModel(this.id, this.mmName, this.enName, this.code, this.regionId,
      this.villageTractId, this.townshipId);

  factory VillageModel.fromJson(Map<String, dynamic> json) =>
      _$VillageModelFromJson(json);
  Map<String, dynamic> toJson() => _$VillageModelToJson(this);
}

@JsonSerializable()
class ProfileContractDetailModel {
  @JsonKey(name: 'borrowed_credit_point')
  final int? borrowedCreditPoint;
  @JsonKey(name: 'used_credit_point')
  final int? usedCreditPoint;
  @JsonKey(name: 'payback_credit_point')
  final int? paybackCreditPoint;
  @JsonKey(name: 'payback_cash_amount')
  final int? paybackCashAmount;
  @JsonKey(name: 'payback_date')
  final String? paybackDate;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'member_id')
  final String? memberId;

  ProfileContractDetailModel(
      {this.memberId,
      this.borrowedCreditPoint,
      this.usedCreditPoint,
      this.paybackCreditPoint,
      this.paybackCashAmount,
      this.paybackDate,
      this.status,
      this.id});
  factory ProfileContractDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileContractDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileContractDetailModelToJson(this);
}

@JsonSerializable()
class MemberLoanModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'ref_id')
  final String refId;
  @JsonKey(name: 'get_back_credit_point')
  final int? getBackCreditPoints;
  @JsonKey(name: 'contract_detail')
  final ProfileContractDetailModel? contractDetailModel;
  @JsonKey(name: 'is_closed')
  final bool? isClosed;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  factory MemberLoanModel.fromJson(Map<String, dynamic> json) =>
      _$MemberLoanModelFromJson(json);

  MemberLoanModel(
      {required this.id,
      required this.refId,
      required this.getBackCreditPoints,
      this.isClosed,
      this.createdAt,
      this.contractDetailModel});
  Map<String, dynamic> toJson() => _$MemberLoanModelToJson(this);
}

@JsonSerializable()
class MemberProfileFinancialModel {
  @JsonKey(name: 'memberLoan')
  final MemberLoanModel? memberLoanModel;
  @JsonKey(name: 'totalAR')
  final int? totalAR;
  @JsonKey(name: 'totalPoint')
  final int? totalPoint;
  @JsonKey(name: 'memberLoanedAmount')
  final int? memberLoanedAmount;

  MemberProfileFinancialModel(
      {this.memberLoanModel,
      this.totalAR,
      this.totalPoint,
      this.memberLoanedAmount});

  factory MemberProfileFinancialModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileFinancialModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfileFinancialModelToJson(this);
}
