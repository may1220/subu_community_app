import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
part 'transactions_list.g.dart';

@JsonSerializable()
class Transactions {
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

  factory Transactions.fromJson(Map<String, dynamic> json) =>
      _$TransactionsFromJson(json);

  Transactions(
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

  Map<String, dynamic> toJson() => _$TransactionsToJson(this);
}

@JsonSerializable()
class TransactionsList {
  @JsonKey(name: 'transcationList')
  final List<Transactions>? transactionsList;
  @JsonKey(name: 'years')
  final List<int>? years;
  @JsonKey(name: 'currrent_year')
  final String currentYear;
  @JsonKey(name: 'metadata')
  final Metadata metadata;

  factory TransactionsList.fromJson(Map<String, dynamic> json) =>
      _$TransactionsListFromJson(json);

  TransactionsList(
      this.transactionsList, this.years, this.currentYear, this.metadata);

  Map<String, dynamic> toJson() => _$TransactionsListToJson(this);
}
