import 'package:ecomerce_app/app.dart';
import 'package:ecomerce_app/data/repositories/authentication/authentication_repository.dart';
import 'package:ecomerce_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  /// -- Widget Binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  /// -- Getx Local storage
  await GetStorage.init();

  /// -- Await Splash untill other item load
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  /// -- Initialized Firebase & Authentication Repository
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,

    
  ).then((FirebaseApp value) => Get.put(AuthenticationRepository(),));
  runApp(const App());
}
