import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:market/config/theme/text_styles.dart';

import 'colors.dart';

/// Class that contains all the different styles of an app
class Style {
  /// Custom page transitions
  static const _pageTransitionsTheme = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: ZoomPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    },
  );

  /// Light style
  static final ThemeData light = ThemeData(
    appBarTheme: AppBarTheme(
        titleTextStyle: TextStyles.title.copyWith(color: Colors.black87),
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
        color: Colors.white,
        systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Color(0xFFA41245),
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.light,
            systemNavigationBarIconBrightness: Brightness.light,
          systemNavigationBarColor: lightPrimaryColor,
        )),
    primaryColor: lightPrimaryColor,
    scaffoldBackgroundColor: lightBgColor,
    pageTransitionsTheme: _pageTransitionsTheme,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: lightAccentColor,
      elevation: 1,
      enableFeedback: true,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white60,
      showSelectedLabels: true,
    ),
    fontFamily: 'Cairo',
    popupMenuTheme: PopupMenuThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: const RoundedRectangleBorder(),
      fillColor: MaterialStateProperty.all(lightAccentColor),
    ), colorScheme: const ColorScheme.light()
        .copyWith(
          primary: lightPrimaryColor,
          secondary: lightPrimaryColor,
          onSecondary: Colors.white,
        )
        .copyWith(secondary: lightAccentColor).copyWith(secondary: lightAccentColor),
  );

  /// Dark style
  static final ThemeData dark = ThemeData(
    appBarTheme: const AppBarTheme(
        elevation: 0,
        color: darkAccentColor,
        systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: darkAccentColor,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.light,
            systemNavigationBarIconBrightness: Brightness.light)),
    brightness: Brightness.dark,
    primaryColor: darkPrimaryColor,
    scaffoldBackgroundColor: darkBackgroundColor,
    pageTransitionsTheme: _pageTransitionsTheme,
    fontFamily: 'Cairo',
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkAccentColor,
      elevation: 1,
      enableFeedback: true,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white60,
      showSelectedLabels: true,
    ),
    radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.all(lightPrimaryColor),
        overlayColor: MaterialStateProperty.all(Colors.white)),
    checkboxTheme: CheckboxThemeData(
        shape: const RoundedRectangleBorder(),
        fillColor: MaterialStateProperty.all(lightPrimaryColor),
        checkColor: MaterialStateProperty.all(Colors.white)),
    popupMenuTheme: PopupMenuThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
    ),
    colorScheme: const ColorScheme.dark()
        .copyWith(
          primary: darkAccentColor,
          secondary: darkAccentColor,
        )
        .copyWith(secondary: darkAccentColor),
  );
}
