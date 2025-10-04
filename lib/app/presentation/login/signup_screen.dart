import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/application/auth_bloc/auth_bloc.dart';
import 'package:market/app/infrastructure/data_sources/local_data_source/auth_local_datasource.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/config/theme/text_styles.dart';
import 'package:market/di/injector.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../home/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  static const route = '/SignUpScreen';

  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  AuthBloc get authBloc => context.read<AuthBloc>();

  OTPBloc get otpBloc => context.read<OTPBloc>();
  late TextEditingController _phoneController;
  late TextEditingController _nameController;
  final emailController = TextEditingController();

  @override
  void initState() {
    _phoneController = TextEditingController();
    _nameController = TextEditingController(text: authBloc.name ?? '');
    if (Platform.isIOS) {
      _getSignedUser();
    }
    super.initState();
  }

  Future<void> _getSignedUser() async {
    final user = await getIt<AuthLocalDataSource>().getSignedUser();
    _nameController.text = user.name ?? '';
    emailController.text = user.email ?? '';
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  final formKsy = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocListener<OTPBloc, OTPState>(
        listener: (context, state) {
          if (state is OPTSent) {
            Navigator.pushNamed(context, OTPScreen.route, arguments: {
              "phone": _phoneController.text,
              "edit": "0",
              "full_name": _nameController.text
            });
          }
          if (state is OTPError) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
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
                        builder: (BuildContext context, value, Widget? child) {
                          return Text(
                            authBloc.email ?? value.text,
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
                            errorStyle: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w300,
                            ),
                            labelStyle: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w300),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color(0xFFA41245), width: 1)),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.red, width: .5)),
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
                            return "phone_number_must_start_with_06_05_07".tr();
                          }
                          return null;
                        },
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            hintText: 'phone_number'.tr(),
                            errorStyle: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w300,
                            ),
                            labelStyle: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w300),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color(0xFFA41245), width: 1)),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.red, width: .5)),
                            filled: true,
                            fillColor: Colors.grey.shade300),
                      ),
                    )
                  ],
                ),
                SizedBox(height: context.width / 3),
                BlocBuilder<OTPBloc, OTPState>(
                  builder: (context, state) {
                    if (state is SendingOTP) {
                      return const CircularProgressIndicator();
                    } else {
                      return MButton(
                          onTap: () {
                            if (formKsy.currentState!.validate()) {
                              otpBloc.sendOTP(_phoneController.text);
                            }
                          },
                          text: 'sign_up'.tr());
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OTPScreen extends StatefulWidget {
  static const route = '/OTPScreen';

  const OTPScreen(
      {Key? key,
      required this.phoneNumber,
      this.editPhoneNuber = false,
      required this.name})
      : super(key: key);
  final String phoneNumber;
  final String? name;
  final bool editPhoneNuber;

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  OTPBloc get otpBloc => context.read<OTPBloc>();

  AuthBloc get authBloc => context.read<AuthBloc>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    otpController.dispose();

    super.dispose();
  }

  final formKsy = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is Authenticated) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    HomeScreen.route, (route) => false);
              }
              if (state is AuthError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
          ),
          BlocListener<OTPBloc, OTPState>(
            listener: (context, state) {
              if (state is OPTVerifyed) {
                if (widget.editPhoneNuber) {
                  Navigator.pop(context, true);
                  return;
                }
                if (Platform.isAndroid) {
                  authBloc
                      .add(SignUpRequested(widget.phoneNumber, widget.name!));
                } else {
                  authBloc.add(SignUpAppleRequested(
                    phone: widget.phoneNumber,
                  ));
                }
              }
              if (state is OTPError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
          ),
        ],
        child: Form(
          key: formKsy,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// use this we_have_sent_otp

                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Text(
                      '${'we_have_sent_otp'.tr()} ${widget.phoneNumber}',
                      style: TextStyles.body,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    // decoration: BoxDecoration(
                    //   color: Colors.grey.shade300,
                    //   borderRadius: BorderRadius.circular(10),
                    // ),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    // alignment: Alignment.centerRight,
                    // width: context.width - 20,
                    // height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: BlocBuilder<OTPBloc, OTPState>(
                      builder: (context, state) {
                        return TextFormField(
                          controller: otpController,
                          style: TextStyles.body,
                          maxLength: otpBloc.otp!.length,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "otp_required".tr();
                            }
                            if (value.length != (otpBloc.otp!.length)) {
                              return "otp_must_be_6_digits"
                                  .tr(args: ["${otpBloc.otp!.length}"]);
                            }
                          },
                          keyboardType: TextInputType.number,
                          onTapOutside: (_) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          decoration: InputDecoration(
                            hintText: 'otp'.tr(),
                            // border: InputBorder.none,
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
              SizedBox(height: context.width / 3),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state is Loading) {
                    return const CircularProgressIndicator();
                  } else {
                    return MButton(
                        onTap: () {
                          if (formKsy.currentState!.validate()) {
                            otpBloc.verifyOTP(otpController.text);
                          }
                        },
                        text: 'continue'.tr());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
