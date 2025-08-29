import 'package:injectable/injectable.dart';
import 'package:vshop/features/invoice/domain/entities/list_request_model.dart';

import '../../../../core/network/api_service.dart';
import '../models/invoice_detail_model.dart';
import '../models/invoice_list_model.dart';

abstract class InvoiceDatasource {
  Future<InvoiceDetailResponseModel> getInvoiceDetail(
      {required String invoiceId});
}

@LazySingleton(as: InvoiceDatasource)
class InvoiceDatasourceImpl implements InvoiceDatasource {
  final ApiService apiService;

  InvoiceDatasourceImpl(this.apiService);

  @override
  Future<InvoiceDetailResponseModel> getInvoiceDetail(
      {required String invoiceId}) {
    return apiService.getInvoiceDetail(invoiceId: invoiceId);
  }
}
