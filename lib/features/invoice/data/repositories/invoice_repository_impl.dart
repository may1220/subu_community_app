import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/helper/network_connection.dart';
import '../../../../injection/injection_container.dart';
import '../../domain/entities/invoice_detail.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../datasources/invoice_datasource.dart';

@LazySingleton(as: InvoiceRepository)
class InvoiceRepositoryImpl implements InvoiceRepository {
  final InvoiceDatasource invoiceDatasource;

  InvoiceRepositoryImpl(this.invoiceDatasource);
  var box = Hive.box<AuthResponse>("login_user");

  @override
  Future<Either<Failure, InvoiceDetail>> getInvoiceDetail(
      {required String invoiceId}) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request

        var response =
            await invoiceDatasource.getInvoiceDetail(invoiceId: invoiceId);
        InvoiceDetail invoiceDetail = response.invoiceListPayload.data;
        return Right(invoiceDetail);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
