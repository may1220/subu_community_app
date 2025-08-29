part of 'user_token_cubit.dart';

enum UserTokenStatus {
  initial,
  loading,
  authenticate,
  unauthenticate,
}

class UserTokenState extends Equatable {
  const UserTokenState._(
      {this.status = UserTokenStatus.initial, this.exception});
  const UserTokenState.unauthenticate()
      : this._(
          status: UserTokenStatus.unauthenticate,
        );

  const UserTokenState.authenticate()
      : this._(
          status: UserTokenStatus.authenticate,
        );
  const UserTokenState.error(Exception e)
      : this._(status: UserTokenStatus.unauthenticate, exception: e);

  const UserTokenState.loading() : this._(status: UserTokenStatus.loading);

  final UserTokenStatus status;
  final Exception? exception;
  // final bool? isForceUpdate;
  // final VersionUpdate? versionUpdate;

  @override
  List<Object> get props => [status];
}
