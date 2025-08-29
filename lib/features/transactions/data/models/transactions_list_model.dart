import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'transactions_list_model.g.dart';

@JsonSerializable()
class TransactionsModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'ref_id')
  final String? refId;
  @JsonKey(name: 'account_id')
  final String? accountId;
  @JsonKey(name: 'account_type')
  final String? accountType;
  @JsonKey(name: 'type')
  final String? type;
  @JsonKey(name: 'description')
  final String? decription;
  @JsonKey(name: 'related_office_id')
  final String? relatedOfficeId;
  @JsonKey(name: 'credit')
  final int? credit;
  @JsonKey(name: 'debit')
  final int? debit;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  factory TransactionsModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionsModelFromJson(json);

  TransactionsModel(
      {this.id,
      this.refId,
      this.accountId,
      this.accountType,
      this.type,
      this.decription,
      this.relatedOfficeId,
      this.credit,
      this.debit,
      this.createdAt,
      this.updatedAt});

  Map<String, dynamic> toJson() => _$TransactionsModelToJson(this);
}

@JsonSerializable()
class TransactionsDataModel {
  @JsonKey(name: 'transcationList')
  final List<TransactionsModel>? transactionsList;
  @JsonKey(name: 'years')
  final List<int>? years;
  @JsonKey(name: 'currrent_year')
  final String? currentYear;

  factory TransactionsDataModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionsDataModelFromJson(json);

  TransactionsDataModel(this.years, this.transactionsList, this.currentYear);

  Map<String, dynamic> toJson() => _$TransactionsDataModelToJson(this);
}

@JsonSerializable()
class TransactionsListPayloadModel {
  @JsonKey(name: 'data')
  final TransactionsDataModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  factory TransactionsListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionsListPayloadModelFromJson(json);

  TransactionsListPayloadModel(this.data, this.metadata);

  Map<String, dynamic> toJson() => _$TransactionsListPayloadModelToJson(this);
}

@JsonSerializable()
class TransactionsListModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final TransactionsListPayloadModel transactionsListPayloadModel;
  TransactionsListModel(this.status, this.statusCode, this.errors,
      this.transactionsListPayloadModel);

  factory TransactionsListModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionsListModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionsListModelToJson(this);
}
