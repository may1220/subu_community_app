part of 'change_pin_cubit.dart';

// @freezed
// class ChangePinState with _$ChangePinState {
//   const factory ChangePinState.initial() = _Initial;
// }

abstract class ChangePinState extends Equatable {}

class ChangePinInitial extends ChangePinState {
  @override
  List<Object?> get props => [];
}

class ChangePinLoading extends ChangePinState {
  @override
  List<Object?> get props => [];
}

class ChangePinSuccess extends ChangePinState {
  final AuthResponse? authResponse;

  ChangePinSuccess({this.authResponse});
  @override
  List<Object?> get props => [authResponse];
}

class ChangePinError extends ChangePinState {
  final Failure failure;

  ChangePinError(this.failure);
  @override
  List<Object?> get props => [failure];
}
