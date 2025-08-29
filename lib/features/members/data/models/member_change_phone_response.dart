class MemberChangePhoneResponse {
  final String? status;
  final int? statusCode;
  final Errors? errors;
  const MemberChangePhoneResponse({this.status, this.statusCode, this.errors});
  MemberChangePhoneResponse copyWith(
      {String? status, int? statusCode, Errors? errors}) {
    return MemberChangePhoneResponse(
        status: status ?? this.status,
        statusCode: statusCode ?? this.statusCode,
        errors: errors ?? this.errors);
  }

  Map<String, Object?> toJson() {
    return {
      'status': status,
      'status_code': statusCode,
      'errors': errors?.toJson()
    };
  }

  static MemberChangePhoneResponse fromJson(Map<String, Object?> json) {
    return MemberChangePhoneResponse(
        status: json['status'] == null ? null : json['status'] as String,
        statusCode:
            json['status_code'] == null ? null : json['status_code'] as int,
        errors: json['errors'] == null
            ? null
            : Errors.fromJson(json['errors'] as Map<String, Object?>));
  }

  @override
  String toString() {
    return '''MemberChangePhoneResponse(
                status:$status,
statusCode:$statusCode,
errors:${errors.toString()}
    ) ''';
  }

  @override
  bool operator ==(Object other) {
    return other is MemberChangePhoneResponse &&
        other.runtimeType == runtimeType &&
        other.status == status &&
        other.statusCode == statusCode &&
        other.errors == errors;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, status, statusCode, errors);
  }
}

class Errors {
  final String? message;
  const Errors({this.message});
  Errors copyWith({String? message}) {
    return Errors(message: message ?? this.message);
  }

  Map<String, Object?> toJson() {
    return {'message': message};
  }

  static Errors fromJson(Map<String, Object?> json) {
    return Errors(
        message: json['message'] == null ? null : json['message'] as String);
  }

  @override
  String toString() {
    return '''Errors(
                message:$message
    ) ''';
  }

  @override
  bool operator ==(Object other) {
    return other is Errors &&
        other.runtimeType == runtimeType &&
        other.message == message;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, message);
  }
}
