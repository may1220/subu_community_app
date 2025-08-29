part of 'member_change_pin_cubit.dart';

enum MemberChangePINStatus { initial, loading, success, failure }

class MemberChangePinState extends Equatable {
  final MemberChangePINStatus status;
  final Failure? failure;
  const MemberChangePinState(
      {this.status = MemberChangePINStatus.initial, this.failure});

  MemberChangePinState copyWith(
      {MemberChangePINStatus? status, Failure? failure}) {
    return MemberChangePinState(
        status: status ?? this.status, failure: failure ?? this.failure);
  }

  @override
  List<Object?> get props => [
        status,
        failure,
      ];
}
