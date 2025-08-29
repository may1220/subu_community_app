part of 'auth_cubit.dart';

abstract class AuthState extends Equatable {}

class AuthInitial extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthLoading extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthSuccess extends AuthState {
  final AuthResponse? authResponse;

  AuthSuccess({this.authResponse});
  @override
  List<Object?> get props => [authResponse];
}

class AuthError extends AuthState {
  final Failure failure;

  AuthError(this.failure);
  @override
  List<Object?> get props => [failure];
}

class AuthErrorWithAttemptExceeds extends AuthState {
  final int duration;

  AuthErrorWithAttemptExceeds(this.duration);
  @override
  List<Object?> get props => [duration];
}
