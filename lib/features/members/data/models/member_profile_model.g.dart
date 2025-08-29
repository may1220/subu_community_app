// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberProfileModel _$MemberProfileModelFromJson(Map<String, dynamic> json) =>
    MemberProfileModel(
      json['status'] as String?,
      json['status_code'] as int?,
      json['errors'] == null
          ? null
          : ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : MemberProfilePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfileModelToJson(MemberProfileModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };

MemberProfilePayloadModel _$MemberProfilePayloadModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfilePayloadModel(
      data:
          MemberProfileDataModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfilePayloadModelToJson(
        MemberProfilePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

MemberProfileDataModel _$MemberProfileDataModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileDataModel(
      memberDetail: MemberProfileDetailModel.fromJson(
          json['member_detail'] as Map<String, dynamic>),
      memberFinancial: json['member_financial'] == null
          ? null
          : MemberProfileFinancialModel.fromJson(
              json['member_financial'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfileDataModelToJson(
        MemberProfileDataModel instance) =>
    <String, dynamic>{
      'member_detail': instance.memberDetail,
      'member_financial': instance.memberFinancial,
    };

MemberProfileDetailModel _$MemberProfileDetailModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileDetailModel(
      ownNoOfArca: json['own_no_of_acre'],
      rentNoOfArca: json['rent_no_of_acre'],
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
      updatedAt: json['updated_at'] as String?,
      committee: json['committee'] == null
          ? null
          : CommitteeModel.fromJson(json['committee'] as Map<String, dynamic>),
      region: json['region'] == null
          ? null
          : RegionModel.fromJson(json['region'] as Map<String, dynamic>),
      township: json['township'] == null
          ? null
          : TownshipModel.fromJson(json['township'] as Map<String, dynamic>),
      villageTract: json['village_tract'] == null
          ? null
          : VillageTractModel.fromJson(
              json['village_tract'] as Map<String, dynamic>),
      id: json['_id'] as String,
      memberId: json['member_id'] as String,
      mmName: json['mm_name'] as String,
      village: json['village'] == null
          ? null
          : VillageModel.fromJson(json['village'] as Map<String, dynamic>),
      nrcNo: json['nrc_no'] as String?,
      farmType: json['farm_type'] == null
          ? null
          : FarmTypeModel.fromJson(json['farm_type'] as Map<String, dynamic>),
      cropType: json['crop_type'] == null
          ? null
          : CropTypeModel.fromJson(json['crop_type'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      phoneNo: json['phone_no'] as String?,
      gender: json['gender'] as String?,
      memberType: json['member_type'] as String?,
      isDisabled: json['is_disabled'] as bool?,
      dateOfBirth: json['date_of_birth'] as String?,
      profileImgPath: json['profile_img_path'] as String?,
      status: json['status'] as String?,
      coinAmount: json['coin_amount'] as int?,
      position: json['position'] == null
          ? null
          : PositionModel.fromJson(json['position'] as Map<String, dynamic>),
      profileUrl: json['profileUrl'] as String?,
      fatherName: json['father_name'] as String?,
    );

Map<String, dynamic> _$MemberProfileDetailModelToJson(
        MemberProfileDetailModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'nrc_no': instance.nrcNo,
      'farm_type': instance.farmType,
      'own_no_of_acre': instance.ownNoOfArca,
      'rent_no_of_acre': instance.rentNoOfArca,
      'phone_no': instance.phoneNo,
      'gender': instance.gender,
      'is_disabled': instance.isDisabled,
      'date_of_birth': instance.dateOfBirth,
      'profile_img_path': instance.profileImgPath,
      'coin_amount': instance.coinAmount,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'member_type': instance.memberType,
      'status': instance.status,
      'position': instance.position,
      'committee': instance.committee,
      'region': instance.region,
      'township': instance.township,
      'village_tract': instance.villageTract,
      'village': instance.village,
      'profileUrl': instance.profileUrl,
      'father_name': instance.fatherName,
    };

RegionModel _$RegionModelFromJson(Map<String, dynamic> json) => RegionModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
    );

Map<String, dynamic> _$RegionModelToJson(RegionModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
    };

TownshipModel _$TownshipModelFromJson(Map<String, dynamic> json) =>
    TownshipModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
      json['region_id'] as String?,
    );

Map<String, dynamic> _$TownshipModelToJson(TownshipModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
      'region_id': instance.regionId,
    };

VillageTractModel _$VillageTractModelFromJson(Map<String, dynamic> json) =>
    VillageTractModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
      json['region_id'] as String?,
      json['township_id'] as String?,
    );

Map<String, dynamic> _$VillageTractModelToJson(VillageTractModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
      'region_id': instance.regionId,
      'township_id': instance.townshipId,
    };

VillageModel _$VillageModelFromJson(Map<String, dynamic> json) => VillageModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['mimu_code'] as String?,
      json['region_id'] as String?,
      json['village_tract_id'] as String?,
      json['township_id'] as String?,
    );

Map<String, dynamic> _$VillageModelToJson(VillageModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'mimu_code': instance.code,
      'region_id': instance.regionId,
      'township_id': instance.townshipId,
      'village_tract_id': instance.villageTractId,
    };

ProfileContractDetailModel _$ProfileContractDetailModelFromJson(
        Map<String, dynamic> json) =>
    ProfileContractDetailModel(
      memberId: json['member_id'] as String?,
      borrowedCreditPoint: json['borrowed_credit_point'] as int?,
      usedCreditPoint: json['used_credit_point'] as int?,
      paybackCreditPoint: json['payback_credit_point'] as int?,
      paybackCashAmount: json['payback_cash_amount'] as int?,
      paybackDate: json['payback_date'] as String?,
      status: json['status'] as String?,
      id: json['_id'] as String?,
    );

Map<String, dynamic> _$ProfileContractDetailModelToJson(
        ProfileContractDetailModel instance) =>
    <String, dynamic>{
      'borrowed_credit_point': instance.borrowedCreditPoint,
      'used_credit_point': instance.usedCreditPoint,
      'payback_credit_point': instance.paybackCreditPoint,
      'payback_cash_amount': instance.paybackCashAmount,
      'payback_date': instance.paybackDate,
      'status': instance.status,
      '_id': instance.id,
      'member_id': instance.memberId,
    };

MemberLoanModel _$MemberLoanModelFromJson(Map<String, dynamic> json) =>
    MemberLoanModel(
      id: json['_id'] as String,
      refId: json['ref_id'] as String,
      getBackCreditPoints: json['get_back_credit_point'] as int?,
      isClosed: json['is_closed'] as bool?,
      createdAt: json['created_at'] as String?,
      contractDetailModel: json['contract_detail'] == null
          ? null
          : ProfileContractDetailModel.fromJson(
              json['contract_detail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberLoanModelToJson(MemberLoanModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ref_id': instance.refId,
      'get_back_credit_point': instance.getBackCreditPoints,
      'contract_detail': instance.contractDetailModel,
      'is_closed': instance.isClosed,
      'created_at': instance.createdAt,
    };

MemberProfileFinancialModel _$MemberProfileFinancialModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileFinancialModel(
      memberLoanModel: json['memberLoan'] == null
          ? null
          : MemberLoanModel.fromJson(
              json['memberLoan'] as Map<String, dynamic>),
      totalAR: json['totalAR'] as int?,
      totalPoint: json['totalPoint'] as int?,
      memberLoanedAmount: json['memberLoanedAmount'] as int?,
    );

Map<String, dynamic> _$MemberProfileFinancialModelToJson(
        MemberProfileFinancialModel instance) =>
    <String, dynamic>{
      'memberLoan': instance.memberLoanModel,
      'totalAR': instance.totalAR,
      'totalPoint': instance.totalPoint,
      'memberLoanedAmount': instance.memberLoanedAmount,
    };
