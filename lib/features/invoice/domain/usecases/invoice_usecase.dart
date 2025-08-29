import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/invoice_detail.dart';
import '../repositories/invoice_repository.dart';

// @LazySingleton()
// class GetInvoiceList {
//   final InvoiceRepository invoiceRepository;

//   GetInvoiceList(this.invoiceRepository);

//   Future<Either<Failure, InvoiceList>> call(
//       bool param, ListRequestModel? listRequestModel) {
//     return invoiceRepository.getInvoiceList(
//         isSettled: param, listRequestModel: listRequestModel);
//   }
// }

@LazySingleton()
class GetInvoiceDetail {
  final InvoiceRepository invoiceRepository;

  GetInvoiceDetail(this.invoiceRepository);

  Future<Either<Failure, InvoiceDetail>> call({required String invoiceId}) {
    return invoiceRepository.getInvoiceDetail(invoiceId: invoiceId);
  }
}
