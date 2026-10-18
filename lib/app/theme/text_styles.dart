import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'colors.dart';

class TextStyles {
  TextStyles._();

  static const String _fontFamily = 'Cairo';

  static const TextStyle _baseStyle = TextStyle(
    fontFamily: _fontFamily,
    height: 1.4,
  );

  static TextStyle get title => _baseStyle.copyWith(
        fontWeight: FontWeight.w400,
        color: lightAccentColor,
        fontSize: 15.sp,
      );

  static TextStyle get caption => _baseStyle.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 12.sp,
      );

  static TextStyle get postTitle => _baseStyle.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 20.sp,
        overflow: TextOverflow.ellipsis,
        color: Colors.white,
      );

  static TextStyle get header => _baseStyle.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  static TextStyle get body => _baseStyle.copyWith(
        fontWeight: FontWeight.w300,
        fontSize: 14.sp,
      );

  static TextStyle get bold14 => _baseStyle.copyWith(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      );
}
