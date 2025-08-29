import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/request_model/member_pin_request.dart';
import 'package:vshop/features/members/domain/usecases/member_usecase.dart';

part 'member_change_pin_state.dart';

@injectable
class MemberChangePinCubit extends Cubit<MemberChangePinState> {
  MemberUsecase usecase;
  MemberChangePinCubit(this.usecase)
      : super(
            const MemberChangePinState(status: MemberChangePINStatus.initial));

  Future<void> changeMemberPIN(
      MemberChangePINRequest request, String memberId) async {
    emit(const MemberChangePinState(status: MemberChangePINStatus.loading));
    var result = await usecase.changeMemberPIN(request, memberId);
    result.fold(
        (l) => emit(MemberChangePinState(
            status: MemberChangePINStatus.failure, failure: l)),
        (r) => emit(
            const MemberChangePinState(status: MemberChangePINStatus.success)));
  }
}
