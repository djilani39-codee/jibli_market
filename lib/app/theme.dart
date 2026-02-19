import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: ZoomPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    cupertinoOverrideTheme: const CupertinoThemeData(),
    primaryTextTheme: GoogleFonts.cairoTextTheme(),
    textTheme: GoogleFonts.cairoTextTheme(),
    colorScheme: const ColorScheme.light(
      primary: secondaryColor,
    ),
    indicatorColor: secondaryColor,
    scaffoldBackgroundColor: primaryColor,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      color: WidgetStateProperty.resolveWith(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return secondarySoft;
          }
          return Colors.white;
        },
      ),
      backgroundColor: Colors.white,
      disabledColor: Colors.grey,
      selectedColor: secondarySoft,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 14,
      ),
      side: BorderSide.none,
      showCheckmark: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      dragHandleColor: grey,
      dragHandleSize: Size(50, 3),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: secondaryColor),
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      hintStyle:
          const TextStyle(color: Colors.grey, fontWeight: FontWeight.w300),
      errorStyle: const TextStyle(
        color: Colors.red,
        fontWeight: FontWeight.w300,
      ),
      labelStyle:
          const TextStyle(color: Colors.grey, fontWeight: FontWeight.w300),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: grey2, width: .5),
        borderRadius: BorderRadius.circular(5),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: grey2, width: .5),
        borderRadius: BorderRadius.circular(5),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(color: grey2, width: .5),
      ),
      outlineBorder: const BorderSide(color: grey2, width: .5),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: secondaryColor, width: 1)),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red, width: .5)),
      fillColor: Colors.white,
      filled: true,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        backgroundColor: WidgetStateProperty.all(primaryColor),
        foregroundColor: WidgetStateProperty.all(secondaryColor),
        fixedSize: WidgetStateProperty.all(
          const Size(double.infinity, 52),
        ),
        textStyle: WidgetStateProperty.all(
          GoogleFonts.cairo(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
          ),
        ),
        side: WidgetStateProperty.all(
          BorderSide(
            color: AppTheme.secondaryColor,
            width: 1,
          ),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      // style: TextButton.styleFrom(
      //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      //   backgroundColor: secondaryColor,
      //   foregroundColor: Colors.white,
      //   fixedSize: const Size(double.infinity, 52),
      //   textStyle: GoogleFonts.ibmPlexSansArabic(
      //     fontWeight: FontWeight.w400,
      //     fontSize: 16.sp,
      //   ),
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(10),
      //   ),
      // ),
      style: ButtonStyle(
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.disabled)) {
              return secondarySoft;
            }
            // if (states.contains(WidgetState.hovered)) {
            //
            // }
            if (states.contains(WidgetState.pressed)) {
              return secondaryColor.withValues(alpha: 0.7); // لون عند الضغط
            }

            if (states.contains(WidgetState.hovered)) {
              return Colors.white;
            }
            if (states.contains(WidgetState.focused)) {
              return Colors.white;
            }
            return secondaryColor;
          },
        ),
        foregroundColor: WidgetStateProperty.all(AppTheme.secondaryColor),
        fixedSize: WidgetStateProperty.all(
          const Size(double.infinity, 52),
        ),
        textStyle: WidgetStateProperty.all(
          GoogleFonts.cairo(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
          ),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return secondaryColor;
          }
          return Colors.white;
        },
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: grey, width: 1),
        foregroundColor: Colors.black,
        textStyle: GoogleFonts.cairo(
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.r),
          side: const BorderSide(color: secondaryColor, width: 1),
        ),
      ),
    ),
  );

  static final cupertinoLightTheme =
      MaterialBasedCupertinoThemeData(materialTheme: lightTheme);

  static const Color primaryColor = Color(0xFFF4F4F4);
  static const Color secondaryColor = Color(0xFFEE2E55);
  static const Color secondarySoft = Color(0xffCEDFDC);
  static const Color grey = Color(0xffABABAB);
  static const Color textGrey = Color(0xffCACACA);
  static const Color textBlack = Color(0xff020202);
  static const Color textBlack2 = Color(0xff303030);
  static const Color black = Color(0xff333333);
  static const Color grey5 = Color(0xffCCCCCC);
  static const Color grey6 = Color(0xff999999);
  static const Color yallow = Color(0xffC7B515);
  static const Color yallowSoft = Color(0xffFAF8E8);
  static const Color red = Color(0xffC63A3A);

  static const Color grey2 = Color(0xffE0E0E0);
  static const Color grey3 = Color(0xff757575);
  static const Color discountColor = Color(0xff57A89A);
}
