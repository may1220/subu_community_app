import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/error/failure.dart';
import '../../../../domain/entities/invoice_list.dart';
import 'unsettle_invoice_cubit.dart';

part 'draft_invoice_state.dart';
part 'draft_invoice_cubit.freezed.dart';

class DraftInvoiceCubit extends Cubit<DraftInvoiceState> {
  DraftInvoiceCubit() : super(const DraftInvoiceState(status: Status.initial));
}
