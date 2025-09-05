import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:vshop/core/utils/hive_util.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/flavors.dart';
import 'package:vshop/injection/injection_container.dart' as di;
import 'package:vshop/features/app/presentation/pages/vshop_app.dart';
import 'package:vshop/firebase_setting.dart' as firebase_config;
import 'package:vshop/lang/codegen_loader.g.dart';
import 'package:vshop/my_bloc_observer.dart';

Future<void> main() async {
  await HiveUtils.registerHive();
  await HiveUtils.openBox<AuthResponse>(Constants.userBox);

  ///Firebase Setup
//  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  ///FCM Initialized
  if (!kIsWeb) {
    await firebase_config.setupFlutterNotifications();
    FirebaseMessaging.onBackgroundMessage(
        firebase_config.firebaseMessagingBackgroundHandler);
  }
  //Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  PlatformDispatcher.instance.onError = (error, stack) {
    // If you wish to record a "non-fatal" exception, please remove the "fatal" parameter
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  ///Localizaiton Initialized
  await EasyLocalization.ensureInitialized();

  ///Load .env
  await dotenv.load(fileName: F.fileName);

  ///Setup Dependency Injecion
  di.configureDependencies();

  ///Bloc observer
  Bloc.observer = MyBlocObserver();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );

  ///Fix Url Path
  setPathUrlStrategy();

  runApp(
    EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('my')],
        path: 'lib/lang', // <-- change the path of the translation files
        fallbackLocale: const Locale('en'),
        assetLoader: const CodegenLoader(),
        startLocale: const Locale('my'),
        child: const VShopApp()),
  );
}
