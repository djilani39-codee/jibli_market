import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../utils/ui/mbutton.dart';

// class ErrorStateWidget extends StatelessWidget {
//   const ErrorStateWidget.network({
//     super.key,
//     required this.onRetry,
//   }) : message = null;
//
//   const ErrorStateWidget.other({
//     super.key,
//     required this.message,
//     required this.onRetry,
//   });
//
//   final VoidCallback onRetry;
//   final String? message;
//
//   bool get isNetwork => message == null;
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Flexible(
//               child: Lottie.asset(
//                 "assets/lottie/closed.json",
//                 // 'assets/lottie/error.json',
//                 width: 120,
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               message ?? 'connection_error'.tr(),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20),
//             MButton(
//               onTap: onRetry,
//               text: 'refresh'.tr(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class UtilsStateWidget extends StatelessWidget {
  const UtilsStateWidget.network({
    super.key,
    required this.onRetry,
    this.buttonText,
  })  : type = _ErrorStateType.network,
        message = null;

  const UtilsStateWidget.other({
    super.key,
    required this.message,
    required this.onRetry,
    this.buttonText,
  }) : type = _ErrorStateType.other;

  const UtilsStateWidget.empty({
    super.key,
    this.message,
    this.onRetry,
    this.buttonText,
  }) : type = _ErrorStateType.empty;

  final VoidCallback? onRetry;
  final String? message;
  final _ErrorStateType type;
  final String? buttonText;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case _ErrorStateType.network:
        return _network(context);

      case _ErrorStateType.other:
        return _other(context);

      case _ErrorStateType.empty:
        return _empty(context);
    }
  }

  Widget _network(BuildContext context) {
    return _base(
      context,
      lottie: "assets/lottie/error.json",
      text: 'connection_error'.tr(),
      showButton: true,
    );
  }

  Widget _other(BuildContext context) {
    return _base(
      context,
      lottie: "assets/lottie/closed.json",
      text: message ?? '',
      showButton: true,
    );
  }

  Widget _empty(BuildContext context) {
    return _base(
      context,
      lottie: "assets/lottie/empty-box.json",
      text: message ?? 'no_data_found'.tr(),
      showButton: true,
      buttonText: buttonText,
    );
  }

  Widget _base(
    BuildContext context, {
    required String lottie,
    required String text,
    required bool showButton,
    String? buttonText,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Lottie.asset(
                lottie,
                width: 120,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              text,
              textAlign: TextAlign.center,
            ),
            if (showButton) ...[
              const SizedBox(height: 20),
              MButton(
                onTap: onRetry!,
                text: buttonText ?? 'refresh'.tr(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

enum _ErrorStateType {
  network,
  other,
  empty,
}
