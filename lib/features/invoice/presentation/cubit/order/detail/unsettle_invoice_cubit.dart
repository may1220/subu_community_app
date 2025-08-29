import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/error/failure.dart';
import '../../../../domain/entities/invoice_list.dart';

part 'unsettle_invoice_state.dart';
part 'unsettle_invoice_cubit.freezed.dart';

class UnsettleInvoiceCubit extends Cubit<UnsettleInvoiceState> {
  UnsettleInvoiceCubit()
      : super(const UnsettleInvoiceState(status: Status.initial));
}
