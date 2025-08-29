import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/domain/entities/member_profile.dart';
import 'package:vshop/features/members/domain/usecases/member_usecase.dart';

part 'member_profile_state.dart';

@lazySingleton
class MemberProfileCubit extends Cubit<MemberProfileState> {
  MemberUsecase memberUsecase;
  MemberProfileCubit(this.memberUsecase)
      : super(const MemberProfileState(status: MemberProfileStatus.initial));

  Future<void> getMemberProfile(String memberId) async {
    emit(const MemberProfileState(status: MemberProfileStatus.loading));

    var result = await memberUsecase.getMemberProfile(memberId);
    result.fold(
        (l) => emit(MemberProfileState(
            status: MemberProfileStatus.failure, failure: l)),
        (r) => emit(MemberProfileState(
            status: MemberProfileStatus.success, memberProfile: r)));
  }
}
