

import 'package:flutter/material.dart';
import 'package:market/config/theme/extension.dart';

import 'animated_sticky_header/colors.dart';

Widget quantityButton(Function onTap, Widget child, {double width = 30}) {
  return Container(
    decoration: BoxDecoration(
        border: Border.all(color: scheme.primary),
        color: Colors.white,
        borderRadius: BorderRadius.circular(5)),
    height: 30,
    width: width,
    alignment: Alignment.center,
    child: child,
  ).ripple(() => onTap());
}