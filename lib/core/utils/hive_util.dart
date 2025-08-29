import 'package:hive_flutter/hive_flutter.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';

class HiveUtils {
  static Future registerHive() async {
    await Hive.initFlutter();
    _register<AuthResponse>(0, AuthResponseAdapter());
  }

  static openBox<T>(String userBox) async {
    if (!Hive.isBoxOpen(userBox)) {
      await Hive.openBox<T>("login_user");
    }
  }
}

void _register<T>(int typeId, TypeAdapter<T> adapter) {
  if (!Hive.isAdapterRegistered(typeId)) {
    Hive.registerAdapter<T>(adapter);
  }
}
