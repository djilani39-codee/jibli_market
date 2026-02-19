import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:market/app/locator.dart';
import 'package:market/app/app.dart';

import 'core/notification.dart';
import 'firebase_options.dart';

// const AndroidNotificationChannel channel = AndroidNotificationChannel(
//   'high_importance_channel',
//   'High Importance Notifications',
//   enableVibration: true,
//   enableLights: true,
//   description: 'This channel is used for important notifications.',
//   importance: Importance.high,
// );
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await EasyLocalization.ensureInitialized();
  // // await AppConfig.init();
  // await Firebase.initializeApp(
  //   // name: Platform.isAndroid ?null: 'name-here',
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  await configureDependencies();
  await NotificationSetUp.init();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(JibliMarketApp());
}
