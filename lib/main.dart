import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_car/app.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/core/local_storage/storage_repository.dart';
import 'package:my_car/core/singletons/service_locator.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  await StorageRepository.getInstance();
  debugRepaintRainbowEnabled = false;

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      /// Navigation Bar
        systemNavigationBarColor: primary,
        systemNavigationBarDividerColor: primary,
        systemNavigationBarIconBrightness: Brightness.light,
        systemNavigationBarContrastEnforced: true,
    ),
  );
  runApp(const MyApp(),);
}
