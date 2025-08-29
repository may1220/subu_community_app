part of 'member_change_phone_cubit.dart';

enum MemberChangePhoneStatus { initial, loading, success, failure }

class MemberChangePhoneState extends Equatable {
  final MemberChangePhoneStatus status;
  final Failure? failure;
  const MemberChangePhoneState(
      {this.status = MemberChangePhoneStatus.initial, this.failure});

  MemberChangePhoneState copyWith(
      {MemberChangePhoneStatus? status, Failure? failure}) {
    return MemberChangePhoneState(
        status: status ?? this.status, failure: failure ?? this.failure);
  }

  @override
  List<Object?> get props => [
        status,
        failure,
      ];
}
