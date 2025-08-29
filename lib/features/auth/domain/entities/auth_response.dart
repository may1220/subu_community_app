import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:vshop/features/auth/data/models/auth_response/auth_response_model.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

@freezed
class AuthResponse with _$AuthResponse {
  @HiveType(typeId: 0)
  factory AuthResponse({
    @HiveField(0) final String? userId,
    @HiveField(1) final String? accessToken,
    @HiveField(2) final String? refreshToken,
    @HiveField(3) final bool? isFirstLogin,
    @HiveField(4) final String? username,
    @HiveField(5) final String? deviceId,
    @HiveField(6) final String? mmName,
    @HiveField(7) final String? enName,
    @HiveField(8) final String? address,
    @HiveField(9) final int? creditPoint,
    @HiveField(12) final int? lastTokenTime,
  }) = _AuthResponse;
  factory AuthResponse.fromModel(AuthResponseModel model) {
    return AuthResponse(
        userId: model.payload?.data?.userId,
        accessToken: model.payload?.data?.accessToken,
        refreshToken: model.payload?.data?.refreshToken,
        isFirstLogin: model.payload?.data?.isFirstLogin,
        username: model.payload?.data?.user?.username,
        deviceId: model.payload?.data?.user?.deviceId,
        mmName: model.payload?.data?.user?.mmName,
        enName: model.payload?.data?.user?.enName,
        address: model.payload?.data?.user?.address,
        creditPoint: model.payload?.data?.user?.creditPoint,
        lastTokenTime: DateTime.now().millisecondsSinceEpoch);
  }
  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
