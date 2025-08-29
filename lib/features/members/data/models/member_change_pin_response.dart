class MemberChangePINResponse {
  final String? status;
  final int? statusCode;
  final Errors? errors;
  const MemberChangePINResponse({this.status, this.statusCode, this.errors});
  MemberChangePINResponse copyWith(
      {String? status, int? statusCode, Errors? errors}) {
    return MemberChangePINResponse(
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

  static MemberChangePINResponse fromJson(Map<String, Object?> json) {
    return MemberChangePINResponse(
        status: json['status'] == null ? null : json['status'] as String,
        statusCode:
            json['status_code'] == null ? null : json['status_code'] as int,
        errors: json['errors'] == null
            ? null
            : Errors.fromJson(json['errors'] as Map<String, Object?>));
  }

  @override
  String toString() {
    return '''MemberChangePINResponse(
                status:$status,
statusCode:$statusCode,
errors:${errors.toString()}
    ) ''';
  }

  @override
  bool operator ==(Object other) {
    return other is MemberChangePINResponse &&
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
