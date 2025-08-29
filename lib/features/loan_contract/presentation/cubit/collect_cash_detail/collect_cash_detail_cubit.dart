import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_detail_response.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';

part 'collect_cash_detail_state.dart';
part 'collect_cash_detail_cubit.freezed.dart';

@Injectable()
class CollectCashDetailCubit extends Cubit<CollectCashDetailState> {
  final GetCollectCashDetail getCollectCashDetailUsecase;
  CollectCashDetailCubit(this.getCollectCashDetailUsecase)
      : super(const CollectCashDetailState.initial());

  Future<void> getCollectCashDetail(CollectCashParam param) async {
    emit(const CollectCashDetailState.loading());
    var result = await getCollectCashDetailUsecase.call(param);
    result.fold((l) => emit(CollectCashDetailState.error(failure: l)),
        (r) => emit(CollectCashDetailState.success(response: r)));
  }
}
