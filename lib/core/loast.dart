import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:toastification/toastification.dart';


showSuccessToast(
  String message,
) {
  toastification.dismissAll();
  // vibrate(HapticsType.success);
  toastification.show(
      type: ToastificationType.success,
      style: ToastificationStyle.minimal,
      title: Text(message),
      dismissDirection: DismissDirection.horizontal,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 2),
      showProgressBar: false);
}

showErrorToast(String message) {
  toastification.dismissAll();
  // vibrate(HapticsType.error);

  toastification.show(
      type: ToastificationType.error,
      style: ToastificationStyle.minimal,
      title: Text(message),
      dismissDirection: DismissDirection.horizontal,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 2),
      showProgressBar: false);
}

showErrorLongToast({required String message}) {
  toastification.dismissAll();
  // vibrate(HapticsType.error);

  toastification.show(
      type: ToastificationType.error,
      style: ToastificationStyle.minimal,
      description: Text(message),
      dismissDirection: DismissDirection.horizontal,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      showProgressBar: false);
}

showWarningToast(
  String message, [
  String? description,
]) {
  toastification.dismissAll();
  // vibrate(HapticsType.warning);

  toastification.show(
      type: ToastificationType.warning,
      style: ToastificationStyle.minimal,
      title: description == null ? Text(message) : null,
      description: description != null ? Text(description) : null,
      dismissDirection: DismissDirection.horizontal,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 2),
      showProgressBar: false);
}

logInToast() {
  toastification.dismissAll();

  toastification.show(
      type: ToastificationType.warning,
      style: ToastificationStyle.minimal,
      title: const Text("note").tr(),
      description: const Text("you_have_to_login_to_see_this_content").tr(),
      dismissDirection: DismissDirection.horizontal,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 2),
      showProgressBar: false);
}
