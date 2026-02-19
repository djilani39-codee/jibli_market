import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/app/application/discount_bloc/discount_bloc.dart';
import 'package:market/app/application/location_bloc/location_bloc.dart';
import 'package:market/app/application/market_bloc/market_bloc.dart';
import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/application/order_bloc/order_bloc.dart';
import 'package:market/app/application/product_bloc/product_bloc.dart';
import 'package:market/app/application/settings_bloc/settings_bloc.dart';
import 'package:market/app/locator.dart';
import 'package:market/app/theme.dart';
import 'package:market/presentation/home/view_models/get_category_view_model.dart';
import 'package:toastification/toastification.dart';
import 'package:upgrader/upgrader.dart';

import '../presentation/market_/view_models/get_markets_view_model.dart';
import 'application/category_bloc/category_bloc.dart';
import 'router.dart';
import 'theme/theme_cubit.dart';
import '../presentation/splash/splash_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class JibliMarketApp extends StatelessWidget {
  const JibliMarketApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      useOnlyLangCode: true,
      saveLocale: true,
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
        Locale('fr'),
      ],
      child: const MarketApp(),
    );
  }
}

class MarketApp extends StatelessWidget {
  const MarketApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>GetAllMarketsViewModel()..fetchMarkets(),
        ),
      ],
      child: ScreenUtilInit(
          designSize: const Size(366, 735),
          enableScaleText: () => false,
          builder: (context, child) {
            return UpgradeAlert(
              upgrader: Upgrader(
                durationUntilAlertAgain: Duration.zero,
                debugLogging: true,
                debugDisplayAlways: true,
                languageCode: context.locale.languageCode,
                messages:
                CustomUpgraderMessages(code: context.locale.languageCode),
                // debugDisplayAlways: true,
                countryCode: 'dz',
                // debugDisplayOnce: true,
              ),
              // navigatorKey: rootNavigatorKey,

              navigatorKey: navigatorKey,
              dialogStyle: UpgradeDialogStyle.material,
              showIgnore: false,
              shouldPopScope: () => false,
              showLater: false,

              showReleaseNotes: false,

              child: ToastificationWrapper(
                child: MaterialApp.router(
                  // navigatorKey: navigatorKey,
                  debugShowCheckedModeBanner: false,
                  // color: Theme.of(context).primaryColor,
                  // darkTheme: context.watch<ThemeCubit>().darkTheme,
                  // themeMode: context.watch<ThemeCubit>().themeMode,
                  // theme: context.watch<ThemeCubit>().lightTheme,
                  theme: AppTheme.lightTheme,
                  // onGenerateRoute: router,
                  // initialRoute: SplashScreen.route,
                  routerConfig: router,

                  localizationsDelegates: context.localizationDelegates,
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                ),
              ),
            );
          }),
    );
  }
}

class CustomUpgraderMessages extends UpgraderMessages {
  /// The primary language subtag for the locale, which defaults to the
  /// system-reported default locale of the device.
  @override
  final String languageCode;

  /// Provide a [code] to override the system-reported default locale.
  CustomUpgraderMessages({String? code})
      : languageCode = (code ?? findLanguageCode()) {
    assert(languageCode.isNotEmpty);
  }

  /// Override the message function to provide custom language localization.
  @override
  String? message(UpgraderMessage messageKey) {
    switch (messageKey) {
      case UpgraderMessage.body:
        return body;
      case UpgraderMessage.buttonTitleIgnore:
        return buttonTitleIgnore;
      case UpgraderMessage.buttonTitleLater:
        return buttonTitleLater;
      case UpgraderMessage.buttonTitleUpdate:
        return buttonTitleUpdate;
      case UpgraderMessage.prompt:
        return prompt;
      case UpgraderMessage.releaseNotes:
        return releaseNotes;
      case UpgraderMessage.title:
        return title;
      default:
    }
    return null;
  }

  /// Determine the current language code, either from the context, or
  /// from the system-reported default locale of the device.
  static String findLanguageCode({BuildContext? context}) {
    Locale? locale;
    if (context != null) {
      locale = Localizations.maybeLocaleOf(context);
    }
    // Get the system locale
    locale ??= PlatformDispatcher.instance.locale;

    final code = locale.languageCode.isEmpty ? 'en' : locale.languageCode;
    return code;
  }

  /// The body of the upgrade message. This string supports mustache style
  /// template variables:
  ///   {{appName}}
  ///   {{currentAppStoreVersion}}
  ///   {{currentInstalledVersion}}
  /// Example:
  ///  'A new version of Upgrader is available! Version 1.2 is now available-you have 1.0.';

  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get body {
    String message;
    switch (languageCode) {
      case 'ar':
        message = 'تم إضافة تحسينات على التطبيق!';
        break;
      case 'en':
      default:
        message = 'Improvements have been added to the application.';
        break;
    }
    return message;
  }

  /// The ignore button title.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get buttonTitleIgnore {
    String message;
    switch (languageCode) {
      case 'ar':
        message = 'تجاهل';
        break;
      case 'bn':
        message = 'বাতিল';
        break;
      case 'da':
        message = 'IGNORER';
        break;
      case 'el':
        message = 'ΑΓΝΟΗΣTΕ';
        break;
      case 'es':
        message = 'IGNORAR';
        break;
      case 'fa':
        message = 'ردکردن';
        break;
      case 'fil':
        message = 'HUWAG PANSININ';
        break;
      case 'fr':
        message = 'IGNORER';
        break;
      case 'de':
        message = 'IGNORIEREN';
        break;
      case 'he':
        message = 'התעלם';
        break;
      case 'hi':
        message = 'नज़रअंदाज़ करना';
        break;
      case 'ht':
        message = 'IGNORE';
        break;
      case 'hu':
        message = 'KIHAGYOM';
        break;
      case 'id':
        message = 'ABAIKAN';
        break;
      case 'it':
        message = 'IGNORA';
        break;
      case 'ja':
        message = '今はしない';
        break;
      case 'kk':
        message = 'ЖОҚ';
        break;
      case 'km':
        message = 'មិនអើពើ';
        break;
      case 'ko':
        message = '무시';
        break;
      case 'lt':
        message = 'IGNORUOTI';
        break;
      case 'mn':
        message = 'Татгалзах';
        break;
      case 'nb':
        message = 'IGNORER';
        break;
      case 'nl':
        message = 'NEGEREN';
        break;
      case 'pt':
        message = 'IGNORAR';
        break;
      case 'pl':
        message = 'IGNORUJ';
        break;
      case 'ru':
        message = 'НЕТ';
        break;
      case 'sv':
        message = 'AVBRYT';
        break;
      case 'ta':
        message = 'புறக்கணி';
        break;
      case 'te':
        message = 'తిరస్కరించండి';
        break;
      case 'tr':
        message = 'YOKSAY';
        break;
      case 'uk':
        message = 'НІ';
        break;
      case 'vi':
        message = 'BỎ QUA';
        break;
      case 'zh':
        message = '不理';
        break;
      case 'en':
      default:
        message = 'IGNORE';
        break;
    }
    return message;
  }

  /// The later button title.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get buttonTitleLater {
    String message;
    switch (languageCode) {
      case 'ar':
      //only minor change here, removing the character at the left top of the arabic word (لاحقاً)
      // before: message = 'لاحقاً';
      //now:
        message = 'لاحقا';
        break;
      case 'bn':
        message = 'পরে';
        break;
      case 'da':
        message = 'SENERE';
        break;
      case 'el':
        message = 'ΑΡΓΟΤΕΡΑ';
        break;
      case 'es':
        message = 'MÁS TARDE';
        break;
      case 'fa':
        message = 'بعدا';
        break;
      case 'fil':
        message = 'MAMAYA';
        break;
      case 'fr':
        message = 'PLUS TARD';
        break;
      case 'de':
        message = 'SPÄTER';
        break;
      case 'he':
        message = 'אחר-כך';
        break;
      case 'hi':
        message = 'बाद में';
        break;
      case 'ht':
        message = 'PITA';
        break;
      case 'hu':
        message = 'KÉSŐBB';
        break;
      case 'id':
        message = 'NANTI';
        break;
      case 'it':
        message = 'DOPO';
        break;
      case 'ja':
        message = '後で通知';
        break;
      case 'kk':
        message = 'КЕЙІН';
        break;
      case 'km':
        message = 'ពេលក្រោយ';
        break;
      case 'ko':
        message = '나중에';
        break;
      case 'lt':
        message = 'ATNAUJINTI VĖLIAU';
        break;
      case 'mn':
        message = 'Дараа суулгах';
        break;
      case 'nb':
        message = 'SENERE';
        break;
      case 'nl':
        message = 'LATER';
        break;
      case 'pt':
        message = 'MAIS TARDE';
        break;
      case 'pl':
        message = 'PÓŹNIEJ';
        break;
      case 'ru':
        message = 'ПОЗЖЕ';
        break;
      case 'sv':
        message = 'SENARE';
        break;
      case 'ta':
        message = 'பிறகு';
        break;
      case 'te':
        message = 'తరువాత';
        break;
      case 'tr':
        message = 'SONRA';
        break;
      case 'uk':
        message = 'ПІЗНІШЕ';
        break;
      case 'vi':
        message = 'ĐỂ SAU';
        break;
      case 'zh':
        message = '以后';
        break;
      case 'en':
      default:
        message = 'LATER';
        break;
    }
    return message;
  }

  /// The update button title.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get buttonTitleUpdate {
    String message;
    switch (languageCode) {
      case 'ar':
        message = 'حدث الآن';
        break;
      case 'bn':
        message = 'এখন আপডেট করুন';
        break;
      case 'da':
        message = 'OPDATER NU';
        break;
      case 'el':
        message = 'ΕΝΗΜΕΡΩΣΗ';
        break;
      case 'es':
        message = 'ACTUALIZAR';
        break;
      case 'fa':
        message = 'بروزرسانی';
        break;
      case 'fil':
        message = 'I-UPDATE NA NGAYON';
        break;
      case 'fr':
        message = 'MAINTENANT';
        break;
      case 'de':
        message = 'AKTUALISIEREN';
        break;
      case 'he':
        message = 'עדכן';
        break;
      case 'hi':
        message = 'अभी अद्यतन करें';
        break;
      case 'ht':
        message = 'MIZAJOU KOUNYE A';
        break;
      case 'hu':
        message = 'FRISSÍTSE MOST';
        break;
      case 'id':
        message = 'PERBARUI SEKARANG';
        break;
      case 'it':
        message = 'AGGIORNA ORA';
        break;
      case 'ja':
        message = 'アップデート';
        break;
      case 'kk':
        message = 'ЖАҢАРТУ';
        break;
      case 'km':
        message = 'អាប់ដេតឥឡូវនេះ';
        break;
      case 'ko':
        message = '지금 업데이트';
        break;
      case 'lt':
        message = 'ATNAUJINTI DABAR';
        break;
      case 'mn':
        message = 'Шинэчлэх';
        break;
      case 'nb':
        message = 'OPPDATER NÅ';
        break;
      case 'nl':
        message = 'NU UPDATEN';
        break;
      case 'pt':
        message = 'ATUALIZAR';
        break;
      case 'pl':
        message = 'AKTUALIZUJ';
        break;
      case 'ru':
        message = 'ОБНОВИТЬ';
        break;
      case 'sv':
        message = 'UPPDATERA NU';
        break;
      case 'ta':
        message = 'இப்பொழுது புதுப்பிக்கவும்';
        break;
      case 'te':
        message = 'అప్‌డేట్‌ చేయండి';
        break;
      case 'tr':
        message = 'ŞİMDİ GÜNCELLE';
        break;
      case 'uk':
        message = 'ОНОВИТИ';
        break;
      case 'vi':
        message = 'CẬP NHẬT';
        break;
      case 'zh':
        message = '更新';
        break;
      case 'en':
      default:
        message = 'UPDATE NOW';
        break;
    }
    return message;
  }

  /// The call to action prompt message.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get prompt {
    String message;
    return "";
    switch (languageCode) {
      case 'ar':
        message = 'هل تفضل أن يتم التحديث الآن';
        break;
      case 'bn':
        message = 'আপনি কি এখনই এটি আপডেট করতে চান?';
        break;
      case 'da':
        message = 'Vil du opdatere nu?';
        break;
      case 'el':
        message = 'Θέλετε να κάνετε την ενημέρωση τώρα;';
        break;
      case 'es':
        message = '¿Le gustaría actualizar ahora?';
        break;
      case 'fa':
        message = 'آیا بروزرسانی می‌کنید؟';
        break;
      case 'fil':
        message = 'Gusto mo bang i-update ito ngayon?';
        break;
      case 'fr':
        message = 'Voulez-vous mettre à jour maintenant ?';
        break;
      case 'de':
        message = 'Möchtest du jetzt aktualisieren?';
        break;
      case 'he':
        message = 'האם תרצה לעדכן עכשיו?';
        break;
      case 'hi':
        message = 'क्या आप इसे अभी अद्यतन करना चाहेंगे?';
        break;
      case 'ht':
        message = 'Èske ou vle mete ajou aplikasyon an kounye a?';
        break;
      case 'hu':
        message = 'Akarja most frissíteni?';
        break;
      case 'id':
        message = 'Apakah Anda ingin memperbaruinya sekarang?';
        break;
      case 'it':
        message = 'Ti piacerebbe aggiornare ora?';
        break;
      case 'ja':
        message = '今すぐアップデートしますか?';
        break;
      case 'kk':
        message = 'Қазір жаңартқыңыз келе ме?';
        break;
      case 'km':
        message = 'តើអ្នកចង់អាប់ដេតវាឥឡូវនេះទេ?';
        break;
      case 'ko':
        message = '지금 업데이트를 시작하시겠습니까?';
        break;
      case 'lt':
        message = 'Ar norite atnaujinti dabar?';
        break;
      case 'mn':
        message = 'Та одоо шинэчлэлтийг татаж авах уу?';
        break;
      case 'nb':
        message = 'Ønsker du å oppdatere nå?';
        break;
      case 'nl':
        message = 'Wil je de app nu updaten?';
        break;
      case 'pt':
        message = 'Você quer atualizar agora?';
        break;
      case 'pl':
        message = 'Czy chciałbyś zaktualizować teraz?';
        break;
      case 'ru':
        message = 'Хотите обновить сейчас?';
        break;
      case 'sv':
        message = 'Vill du uppdatera nu?';
        break;
      case 'ta':
        message = 'இப்போது புதுப்பிக்க விரும்புகிறீர்களா?';
        break;
      case 'te':
        message = 'మీరు దీన్ని ఇప్పుడే అప్‌డేట్ చేయాలనుకుంటున్నారా?';
        break;
      case 'tr':
        message = 'Şimdi güncellemek ister misiniz?';
        break;
      case 'uk':
        message = 'Бажаєте оновити зараз?';
        break;
      case 'vi':
        message = 'Bạn có muốn cập nhật ứng dụng?';
        break;
      case 'zh':
        message = '您现在要更新应用程序吗？';
        break;
      case 'en':
      default:
        message = 'Would you like to update it now?';
        break;
    }
    return message;
  }

  /// The release notes message.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get releaseNotes {
    String message;
    switch (languageCode) {
      case 'ar':
        message = 'تفاصيل الاصدار';
        break;
      case 'da':
        message = 'Udgivelsesnoter';
        break;
      case 'de':
        message = 'Versionshinweise';
        break;
      case 'es':
        message = 'Notas De Lanzamiento';
        break;
      case 'fr':
        message = 'Notes de version';
        break;
      case 'he':
        message = 'חדש בגרסה';
        break;
      case 'hi':
        message = 'रिहाई टिप्पणी';
        break;
      case 'id':
        message = 'Catatan Rilis';
        break;
      case 'it':
        message = 'Note di rilascio';
        break;
      case 'ja':
        message = 'リリースノート';
        break;
      case 'pt':
        message = 'Novidades';
        break;
      case 'ru':
        message = 'Информация о выпуске';
        break;
      case 'te':
        message = 'విడుదల గమనికలు';
        break;
      case 'tr':
        message = 'Yayın Notları';
        break;

      case 'bn':
      case 'el':
      case 'fa':
      case 'fil':
      case 'ht':
      case 'hu':
      case 'kk':
      case 'km':
      case 'ko':
      case 'lt':
      case 'mn':
      case 'nb':
      case 'nl':
      case 'pl':
      case 'sv':
      case 'ta':
      case 'uk':
      case 'vi':
      case 'zh':
      case 'en':
      default:
        message = 'Release Notes';
        break;
    }
    return message;
  }

  /// The alert dialog title.
  /// Override this getter to provide a custom value. Values provided in the
  /// [message] function will be used over this value.
  @override
  String get title {
    String message;
    switch (languageCode) {
      case 'ar':
        message = 'تحديث جديد';
        break;
      case 'en':
      default:
        message = 'New Update';
        break;
    }
    return message;
  }
}
