import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String? title;
  final String? message;
  const Failure(this.title, this.message,
      [List properties = const <dynamic>[]]);
}

class ServerFailure extends Failure {
  final String? title;
  final String? message;

  const ServerFailure(this.title, this.message) : super(title, message);

  @override
  List<Object?> get props => <dynamic>[title, message];
}

class LoginAttemptExceedFailure extends Failure {
  final String? title;
  final String? message;

  const LoginAttemptExceedFailure(this.title, this.message)
      : super(title, message);

  @override
  List<Object?> get props => <dynamic>[title, message];
}

class UserDeactivateFailure extends Failure {
  final String? title;
  final String? message;

  const UserDeactivateFailure(this.title, this.message) : super(title, message);

  @override
  List<Object?> get props => <dynamic>[title, message];
}

class CacheFailure extends Failure {
  final String? title;
  final String? message;

  const CacheFailure(this.title, this.message) : super(title, message);

  @override
  List<Object?> get props => <dynamic>["Error occur for empty cache", message];
}

class ConnectionFailure extends Failure {
  final String? title;

  final String? message;

  const ConnectionFailure(this.title, this.message) : super(title, message);
  @override
  List<Object?> get props => <dynamic>[
        title,
        message,
      ];
}

class UnknownFailure extends Failure {
  final String? title;

  final String? message;

  const UnknownFailure(this.title, this.message) : super(title, message);

  @override
  List<Object?> get props => [title, message];
}
