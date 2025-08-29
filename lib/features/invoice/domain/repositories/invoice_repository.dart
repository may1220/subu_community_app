import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/invoice_detail.dart';

abstract class InvoiceRepository {
  Future<Either<Failure, InvoiceDetail>> getInvoiceDetail(
      {required String invoiceId});
}
