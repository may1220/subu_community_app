// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AuthResponseAdapter extends TypeAdapter<_$_AuthResponse> {
  @override
  final int typeId = 0;

  @override
  _$_AuthResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$_AuthResponse(
      userId: fields[0] as String?,
      accessToken: fields[1] as String?,
      refreshToken: fields[2] as String?,
      isFirstLogin: fields[3] as bool?,
      username: fields[4] as String?,
      deviceId: fields[5] as String?,
      mmName: fields[6] as String?,
      enName: fields[7] as String?,
      address: fields[8] as String?,
      creditPoint: fields[9] as int?,
      lastTokenTime: fields[12] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, _$_AuthResponse obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.accessToken)
      ..writeByte(2)
      ..write(obj.refreshToken)
      ..writeByte(3)
      ..write(obj.isFirstLogin)
      ..writeByte(4)
      ..write(obj.username)
      ..writeByte(5)
      ..write(obj.deviceId)
      ..writeByte(6)
      ..write(obj.mmName)
      ..writeByte(7)
      ..write(obj.enName)
      ..writeByte(8)
      ..write(obj.address)
      ..writeByte(9)
      ..write(obj.creditPoint)
      ..writeByte(12)
      ..write(obj.lastTokenTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_AuthResponse _$$_AuthResponseFromJson(Map<String, dynamic> json) =>
    _$_AuthResponse(
      userId: json['userId'] as String?,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      isFirstLogin: json['isFirstLogin'] as bool?,
      username: json['username'] as String?,
      deviceId: json['deviceId'] as String?,
      mmName: json['mmName'] as String?,
      enName: json['enName'] as String?,
      address: json['address'] as String?,
      creditPoint: json['creditPoint'] as int?,
      lastTokenTime: json['lastTokenTime'] as int?,
    );

Map<String, dynamic> _$$_AuthResponseToJson(_$_AuthResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'isFirstLogin': instance.isFirstLogin,
      'username': instance.username,
      'deviceId': instance.deviceId,
      'mmName': instance.mmName,
      'enName': instance.enName,
      'address': instance.address,
      'creditPoint': instance.creditPoint,
      'lastTokenTime': instance.lastTokenTime,
    };
