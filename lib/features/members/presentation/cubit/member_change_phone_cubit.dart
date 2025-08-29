import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../data/models/request_model/member_change_phone_request.dart';
import '../../domain/usecases/member_usecase.dart';

part 'member_change_phone_state.dart';

@injectable
class MemberChangePhoneCubit extends Cubit<MemberChangePhoneState> {
  MemberUsecase usecase;

  MemberChangePhoneCubit(this.usecase) : super(MemberChangePhoneState());

  Future<void> changeMemberPhone(
      MemberChangePhoneRequest request, String memberId) async {
    emit(const MemberChangePhoneState(status: MemberChangePhoneStatus.loading));
    var result = await usecase.changeMemberPhone(request, memberId);
    result.fold(
        (l) => emit(MemberChangePhoneState(
            status: MemberChangePhoneStatus.failure, failure: l)),
        (r) => emit(const MemberChangePhoneState(
            status: MemberChangePhoneStatus.success)));
  }
}
