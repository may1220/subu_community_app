import 'package:vshop/core/utils/core_mapper.dart';
import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/transactions/data/models/transactions_list_model.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';

class TransactionsMapper
    implements CoreMapper<TransactionsListModel, TransactionsList> {
  @override
  TransactionsList mapToDomain(TransactionsListModel model) {
    var data = model.transactionsListPayloadModel.data;
    return TransactionsList(
        data.transactionsList
            ?.map((e) => Transactions(
                id: e.id,
                refId: e.refId,
                accountId: e.accountId,
                accountType: e.accountType,
                type: e.type,
                decription: e.decription,
                relatedOfficeId: e.relatedOfficeId,
                credit: e.credit,
                debit: e.debit,
                createdAt: e.createdAt,
                updatedAt: e.updatedAt))
            .toList(),
        data.years?.map((e) => e).toList(),
        data.currentYear!,
        Mapper.metadataFromModel(model.transactionsListPayloadModel.metadata!));
  }

  @override
  TransactionsListModel mapToModel(TransactionsList domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}
