import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/src/easy_localization_controller.dart';
import 'package:easy_localization/src/localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../firebase_options.dart';
import '../data/services/auth/auth_service.dart';

@pragma('vm:entry-point')
Future<void> onDidReceiveBackgroundNotificationResponse(
    NotificationResponse response) async {}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Messages with a `notification` payload are already displayed by the OS
  // while the app is in the background/terminated; showing them again here
  // produced duplicates. Only data-only messages need a local notification.
  if (message.notification != null) return;

  await initTranslation();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterLocalNotificationsPlugin().show(
    payload: jsonEncode(message.data),
    message.messageId.hashCode,
    _title(message),
    _body(message),
    const NotificationDetails(
      android: AndroidNotificationDetails(
        "jibli_notifications",
        "High Importance Notifications",
      ),
    ),
  );
}

String _title(RemoteMessage message) =>
    message.notification?.title ?? message.data["title"]?.toString() ?? "";

String _body(RemoteMessage message) =>
    message.notification?.body ?? message.data["body"]?.toString() ?? "";

initTranslation() async {
  await EasyLocalizationController.initEasyLocation();

  final controller = EasyLocalizationController(
    saveLocale: true,
    //mandatory to use EasyLocalizationController.savedLocale
    fallbackLocale: const Locale("ar"),
    supportedLocales: [const Locale("ar"), const Locale("fr")],
    assetLoader: const RootBundleAssetLoader(),
    useOnlyLangCode: false,
    useFallbackTranslations: true,
    path: 'assets/translations',
    onLoadError: (FlutterError e) {},
  );
  await controller.loadTranslations();

  Localization.load(controller.locale,
      translations: controller.translations,
      fallbackTranslations: controller.fallbackTranslations);
}

class NotificationSetUp {
  static bool _initialized = false;

  static Future<void> init() async {
    // MainView can be mounted more than once (e.g. logout then login); a second
    // onMessage listener would show every foreground notification twice.
    if (_initialized) return;
    _initialized = true;

    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      /// background
      FirebaseMessaging.onMessageOpenedApp.listen((event) async {});

      /// terminated
      messaging.getInitialMessage().then(
        (value) async {
          if (value == null) return;
        },
      );

      await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      await _setUpNotifications();
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      messaging.onTokenRefresh.listen(
        (token) async {
          try {
            await saveTokenService(token: token);
          } catch (e) {}
        },
      );

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        // iOS already presents `notification` messages in the foreground via
        // setForegroundNotificationPresentationOptions above.
        if (Platform.isIOS && message.notification != null) return;

        FlutterLocalNotificationsPlugin().show(
          payload: jsonEncode(message.data),
          message.messageId.hashCode,
          _title(message),
          _body(message),
          NotificationDetails(
            android: AndroidNotificationDetails(
              styleInformation: BigTextStyleInformation(_body(message).tr()),
              "jibli_notifications",
              "High Importance Notifications",
            ),
            iOS: const DarwinNotificationDetails(
              presentAlert: true,
              badgeNumber: 1,
              presentSound: true,
              presentBanner: true,
              presentList: true,
              presentBadge: true,
            ),
          ),
        );
      });

      await _subscribeToTopics(messaging);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// On iOS, FCM can't subscribe to topics until the APNs token has been
  /// delivered (it throws `apns-token-not-set`), which happens asynchronously
  /// after the permission prompt. Wait for it instead of failing silently.
  static Future<void> _subscribeToTopics(FirebaseMessaging messaging) async {
    if (Platform.isIOS) {
      String? apnsToken = await messaging.getAPNSToken();
      for (var i = 0; apnsToken == null && i < 10; i++) {
        await Future.delayed(const Duration(seconds: 1));
        apnsToken = await messaging.getAPNSToken();
      }
      if (apnsToken == null) {
        debugPrint('FCM: APNs token not available, topics not subscribed');
        return;
      }
    }

    await messaging.subscribeToTopic("jibli_client");
    await messaging.subscribeToTopic("test");
    debugPrint(
        'FCM: subscribed to topics, token: ${await messaging.getToken()}');
  }

  static _setUpNotifications() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'jibli_notifications', // id
      'jibli', // title
      importance: Importance.max,
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings("@mipmap/ic_launcher");
    DarwinInitializationSettings initializationSettingsDarwin =
        const DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
      // onDidReceiveLocalNotification:
      //     (int id, String? title, String? body, String? payload) {
      //   navigateToDestination(jsonDecode(payload ?? "{}"));
      // },
    );
    InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveBackgroundNotificationResponse:
          onDidReceiveBackgroundNotificationResponse,
    );
  }
}
