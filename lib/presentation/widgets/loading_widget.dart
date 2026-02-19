import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({this.color = Colors.white, this.size = 18, super.key});
  final Color color;
  final int size;
  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.discreteCircle(
      size: size.h,
      color: color,
      thirdRingColor: color,
      secondRingColor: color,
    );
  }
}
