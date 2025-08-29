import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:vshop/firebase_options_dev.dart';

import 'flavors.dart';

import 'main.dart' as runner;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  F.appFlavor = Flavor.DEV;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await runner.main();
}
