// import 'package:easy_localization/easy_localization.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:hive/hive.dart';
// import 'package:hydrated_bloc/hydrated_bloc.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_strategy/url_strategy.dart';
// import 'package:vshop/core/utils/hive_util.dart';
// import 'package:vshop/core/utils/util.dart';
// import 'package:vshop/features/auth/domain/entities/auth_response.dart';
// import 'package:vshop/flavors.dart';
// import 'package:vshop/injection/injection_container.dart' as di;
// import 'package:vshop/features/app/presentation/pages/vshop_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:vshop/firebase_options_staging.dart';
// import 'package:vshop/firebase_setting.dart' as firebase_config;
// import 'package:vshop/lang/codegen_loader.g.dart';
// import 'package:vshop/my_bloc_observer.dart';
import 'flavors.dart';

import 'main.dart' as runner;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  F.appFlavor = Flavor.STAGING;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await runner.main();
}
