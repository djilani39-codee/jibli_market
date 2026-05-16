import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:market/app/router.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/presentation/login/otp_view.dart';
import 'package:market/presentation/login/view_model/send_otp_view_model.dart';
import 'package:market/presentation/login/view_model/sign_up_view_model.dart';

import '../../app/theme/text_styles.dart';
import '../../core/helpers/base_state.dart';
import '../../core/loast.dart';
import '../../data/services/auth/request/auth_request.dart';
import '../widgets/loading_widget.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key, required this.googleSignInAccount});

  final GoogleSignInAccount googleSignInAccount;

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  // AuthBloc get authBloc => context.read<AuthBloc>();

  // OTPBloc get otpBloc => context.read<OTPBloc>();
  late TextEditingController _phoneController;
  late TextEditingController _nameController;
  late TextEditingController emailController;

  @override
  void initState() {
    _phoneController = TextEditingController();
    _nameController =
        TextEditingController(text: widget.googleSignInAccount.displayName);
    emailController =
        TextEditingController(text: widget.googleSignInAccount.email);

    super.initState();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  final formKsy = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SendOtpViewModel(),
        ),
        BlocProvider(
          create: (context) => SignUpViewModel(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(),
        body: MultiBlocListener(
          listeners: [
            BlocListener<SendOtpViewModel, BaseState>(
              listener: (context, state) {
                if (state.isSuccess) {
                  showSuccessToast("code_sent_successfully".tr());

                  final result = state.data;
                  OtpView.open(
                          context: context,
                          phone: _phoneController.text,
                          resource: result)
                      .then(
                    (value) {
                      if (value == true) {
                        context.read<SignUpViewModel>().singUp(
                              request: LoginRequest(
                                phone: _phoneController.text,
                                name: _nameController.text,
                                password: widget.googleSignInAccount.id,
                                email: emailController.text,
                              ),
                            );
                      }
                    },
                  );
                }

                if (state.exception != null) {
                  state.exception?.maybeWhen(
                    orElse: () => showErrorToast("something_went_wrong".tr()),
                    other: (m) => showErrorToast("something_went_wrong".tr()),
                    network: () => showErrorToast("no_connection".tr()),
                  );
                }
              },
            ),
            BlocListener<SignUpViewModel, BaseState>(
              listener: (context, state) {
                if (state.isSuccess) {
                  context.goNamed(Routes.markets.name);
                }

                if (state.exception != null) {
                  state.exception?.maybeWhen(
                    orElse: () => showErrorToast("something_went_wrong".tr()),
                    other: (m) => showErrorToast("something_went_wrong".tr()),
                    network: () => showErrorToast("no_connection".tr()),
                  );
                }
              },
            )
          ],
          child: Form(
            key: formKsy,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: context.width / 3),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        alignment: Alignment.centerRight,
                        width: context.width - 20,
                        height: 55,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ValueListenableBuilder(
                          valueListenable: emailController,
                          builder:
                              (BuildContext context, value, Widget? child) {
                            return Text(
                              value.text,
                              style: TextStyles.body,
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: TextFormField(
                          controller: _nameController,
                          style: TextStyles.body,
                          validator: (value) {
                            /// mast start with 06 , 05 , 07
                            /// and must be 10 digits
                            if (value == null || value.isEmpty) {
                              return "name_is_required".tr();
                            }
                          },
                          onTapOutside: (_) => FocusScope.of(context).unfocus(),
                          decoration: InputDecoration(
                              hintText: 'full_name'.tr(),
                              filled: true,
                              fillColor: Colors.grey.shade300),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: TextFormField(
                          controller: _phoneController,
                          style: TextStyles.body,
                          maxLength: 10,
                          validator: (value) {
                            /// mast start with 06 , 05 , 07
                            /// and must be 10 digits
                            if (value == null || value.isEmpty) {
                              return "phone_number_required".tr();
                            }
                            if (value.length != 10) {
                              return "phone_number_must_be_10_digits".tr();
                            }
                            if (!RegExp(r'^(06|05|07)[0-9]{8}$')
                                .hasMatch(value)) {
                              return "phone_number_must_start_with_06_05_07"
                                  .tr();
                            }
                            return null;
                          },
                          onTapOutside: (_) => FocusScope.of(context).unfocus(),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'phone_number'.tr(),
                            filled: true,
                            fillColor: Colors.grey.shade300,
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: context.width / 3),
                  BlocBuilder<SendOtpViewModel, BaseState>(
                    builder: (context, state) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () {
                              if (formKsy.currentState!.validate()) {
                                context
                                    .read<SendOtpViewModel>()
                                    .sendOtp(phone: _phoneController.text);
                              }
                            },
                            child: state.maybeWhen(
                              loading: () => const LoadingWidget(),
                              orElse: () => Text('sign_up'.tr(),
                                  style: TextStyles.body.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  )),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // BlocBuilder<OTPBloc, OTPState>(
                  //   builder: (context, state) {
                  //     if (state is SendingOTP) {
                  //       return const CircularProgressIndicator();
                  //     } else {
                  //       return MButton(
                  //           onTap: () {
                  //             if (formKsy.currentState!.validate()) {
                  //               otpBloc.sendOTP(_phoneController.text);
                  //             }
                  //           },
                  //           text: 'sign_up'.tr());
                  //     }
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
