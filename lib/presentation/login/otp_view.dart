import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpView extends StatefulWidget {
  static const route = '/OTPScreen';

  const OtpView(
      {super.key,
        required this.phoneNumber,
        this.isEditing = false,
        required this.name});
  final String phoneNumber;
  final String? name;
  final bool isEditing;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  // OTPBloc get otpBloc => context.read<OTPBloc>();
  //
  // AuthBloc get authBloc => context.read<AuthBloc>();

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
          // BlocListener<AuthBloc, AuthState>(
          //   listener: (context, state) {
          //     if (state is Authenticated) {
          //       Navigator.of(context).pushNamedAndRemoveUntil(
          //           HomeScreen.route, (route) => false);
          //     }
          //     if (state is AuthError) {
          //       ScaffoldMessenger.of(context)
          //           .showSnackBar(SnackBar(content: Text(state.error)));
          //     }
          //   },
          // ),
          // BlocListener<OTPBloc, OTPState>(
          //   listener: (context, state) {
          //     if (state is OPTVerifyed) {
          //       if (widget.editPhoneNuber) {
          //         Navigator.pop(context, true);
          //         return;
          //       }
          //       if (Platform.isAndroid) {
          //         authBloc
          //             .add(SignUpRequested(widget.phoneNumber, widget.name!));
          //       } else {
          //         authBloc.add(SignUpAppleRequested(
          //           phone: widget.phoneNumber,
          //         ));
          //       }
          //     }
          //     if (state is OTPError) {
          //       ScaffoldMessenger.of(context)
          //           .showSnackBar(SnackBar(content: Text(state.error)));
          //     }
          //   },
          // ),
        ],
        child: Form(
          key: formKsy,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Column(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     /// use this we_have_sent_otp
              //
              //     Container(
              //       margin: const EdgeInsets.symmetric(
              //           horizontal: 10, vertical: 10),
              //       child: Text(
              //         '${'we_have_sent_otp'.tr()} ${widget.phoneNumber}',
              //         style: TextStyles.body,
              //       ),
              //     ),
              //     const SizedBox(height: 20),
              //
              //     Container(
              //       // decoration: BoxDecoration(
              //       //   color: Colors.grey.shade300,
              //       //   borderRadius: BorderRadius.circular(10),
              //       // ),
              //       margin: const EdgeInsets.symmetric(
              //           horizontal: 10, vertical: 10),
              //       // alignment: Alignment.centerRight,
              //       // width: context.width - 20,
              //       // height: 55,
              //       padding: const EdgeInsets.symmetric(horizontal: 20),
              //       child: BlocBuilder<OTPBloc, OTPState>(
              //         builder: (context, state) {
              //           return TextFormField(
              //             controller: otpController,
              //             style: TextStyles.body,
              //             maxLength: otpBloc.otp!.length,
              //             validator: (value) {
              //               if (value == null || value.isEmpty) {
              //                 return "otp_required".tr();
              //               }
              //               if (value.length != (otpBloc.otp!.length)) {
              //                 return "otp_must_be_6_digits"
              //                     .tr(args: ["${otpBloc.otp!.length}"]);
              //               }
              //             },
              //             keyboardType: TextInputType.number,
              //             onTapOutside: (_) {
              //               FocusManager.instance.primaryFocus?.unfocus();
              //             },
              //             decoration: InputDecoration(
              //               hintText: 'otp'.tr(),
              //               // border: InputBorder.none,
              //             ),
              //           );
              //         },
              //       ),
              //     )
              //   ],
              // ),
              // SizedBox(height: context.width / 3),
              // BlocBuilder<AuthBloc, AuthState>(
              //   builder: (context, state) {
              //     if (state is Loading) {
              //       return const CircularProgressIndicator();
              //     } else {
              //       return MButton(
              //           onTap: () {
              //             if (formKsy.currentState!.validate()) {
              //               otpBloc.verifyOTP(otpController.text);
              //             }
              //           },
              //           text: 'continue'.tr());
              //     }
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}