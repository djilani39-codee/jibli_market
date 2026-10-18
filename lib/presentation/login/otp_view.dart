import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/core/loast.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/models/user.dart';
import 'package:market/presentation/login/view_model/update_profile_view_model.dart';
import 'package:pinput/pinput.dart';

import '../../app/locator.dart';
import '../../app/theme.dart';
import '../../core/helpers/base_state.dart';
import '../widgets/loading_widget.dart';

class OtpView extends StatefulWidget {
  const OtpView({
    super.key,
    required this.phoneNumber,
    required this.resource,
    required this.name,
  });

  final String phoneNumber;
  final String? name;

  final OtpResource resource;

  @override
  State<OtpView> createState() => _OtpViewState();

  static Future<T?> open<T>({
    required BuildContext context,
    required String phone,
    String? name,
    required OtpResource resource,
    bool isScrollControlled = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      builder: (_) {
        return ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          child: OtpView(
            phoneNumber: phone,
            resource: resource,
            name: name,
          ),
        );
      },
    );
  }
}

class _OtpViewState extends State<OtpView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateProfileVM(),
      child: Builder(builder: (context) {
        return BlocListener<UpdateProfileVM, BaseState>(
          listener: (context, state) {
            if (state.isSuccess) {
              showSuccessToast("profile_updated_succefully".tr());
              context.pop(true);
            }
            if (state.exception != null) {
              state.exception?.maybeWhen(
                orElse: () => showErrorToast("something_went_wrong".tr()),
                other: (m) => showErrorToast("something_went_wrong".tr()),
                network: () => showErrorToast("no_connection".tr()),
              );
            }
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text("confirm_otp".tr()),
            ),
            body: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${"we_have_sent_otp".tr()} ${widget.phoneNumber}',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Pinput(
                              controller: otpController,
                              length: widget.resource.length ?? 6,
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              keyboardType: TextInputType.number,
                              inputFormatters: [],
                              focusedPinTheme: PinTheme(
                                margin: EdgeInsets.symmetric(horizontal: 3.w),
                                width: 50.h,
                                height: 50.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: AppTheme.secondaryColor),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              defaultPinTheme: PinTheme(
                                margin: EdgeInsets.symmetric(horizontal: 3.w),
                                width: 50.h,
                                height: 50.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: AppTheme.grey2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              crossAxisAlignment: CrossAxisAlignment.center,
                              // forceErrorState: false,
                              // errorText: state.whenOrNull(
                              //   error: (exception) => exception.whenOrNull(
                              //     invalidInput: (message) =>
                              //         "invalid_code".tr(),
                              //   ),
                              // ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "otp_required".tr();
                                }
                                if (value != widget.resource.code) {
                                  return "invalid_code".tr();
                                }
                                return null;
                              },
                              onCompleted: (pin) {
                                if (_formKey.currentState!.validate()) {
                                  if (!sl<AuthUtils>().isUserLoggedIn()) {
                                    context.pop(true);
                                    return;
                                  }
                                  final user = sl<AuthUtils>()
                                      .getUser(parser: User.fromJson);
                                  final newUser = user?.copyWith(
                                    name: widget.name,
                                    phone: widget.phoneNumber,
                                  );
                                  if (newUser != null) {
                                    context
                                        .read<UpdateProfileVM>()
                                        .update(request: newUser);
                                  }
                                }
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: Builder(builder: (context) {
                              return ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    if (!sl<AuthUtils>().isUserLoggedIn()) {
                                      context.pop(true);
                                      return;
                                    }
                                    final user = sl<AuthUtils>()
                                        .getUser(parser: User.fromJson);
                                    final newUser = user?.copyWith(
                                      name: widget.name,
                                      phone: widget.phoneNumber,
                                    );
                                    if (newUser != null) {
                                      context
                                          .read<UpdateProfileVM>()
                                          .update(request: newUser);
                                    }
                                  }
                                },
                                child: BlocBuilder<UpdateProfileVM, BaseState>(
                                  builder: (context, state) {
                                    if (state.isLoading) {
                                      return const LoadingWidget(
                                        color: AppTheme.secondaryColor,
                                      );
                                    }
                                    return Text("continue".tr());
                                  },
                                ),
                              );
                            }),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
