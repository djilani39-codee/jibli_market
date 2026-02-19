import 'package:flutter/material.dart';

import 'colors.dart';

class TextStyles {
  TextStyles._();

  static TextStyle get title {
    return const TextStyle(
      fontWeight: FontWeight.w400,
      fontFamily: 'Cairo',
      color: lightAccentColor,
      fontSize: 17,
      height: 1.5,
    );
  }

  static TextStyle get caption {
    return const TextStyle(
      fontWeight: FontWeight.w400,
      fontFamily: 'Cairo',
      fontSize: 12,
      height: 1,
    );
  }

  static TextStyle get postTitle {
    return const TextStyle(
        fontFamily: 'Cairo',
        height: 1.2,
        fontWeight: FontWeight.w700,
        fontSize: 20,
        overflow: TextOverflow.ellipsis,
        color: Colors.white);
  }

  static TextStyle get header {
    return const TextStyle(
      fontFamily: 'Cairo',
      height: 1.4,
      fontWeight: FontWeight.w400,
      fontSize: 14,
    );
  }

  static TextStyle get body {
    return const TextStyle(
      fontFamily: 'Cairo',
      height: 1.4,
      fontWeight: FontWeight.w300,
      fontSize: 14,
    );
  }

  static TextStyle get subtitleStyle {
    return const TextStyle(fontSize: 14, fontWeight: FontWeight.bold);
  }

  static TextStyle get userNameStyle {
    return const TextStyle(fontSize: 14, fontWeight: FontWeight.bold);
  }

  static TextStyle get textStyle14 {
    return const TextStyle(fontSize: 14, fontWeight: FontWeight.bold);
  }
}
