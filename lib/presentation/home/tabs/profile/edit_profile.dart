import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/application/auth_bloc/auth_bloc.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../../../app/router.dart';
import '../../../../models/user.dart';


class EditProfile extends StatefulWidget {
  static const route = '/EditProfile';
  final User user;
  bool enableEdit = false;

  EditProfile({
    Key? key,
    required this.user,
  }) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late TextEditingController nameController;

  late TextEditingController phoneController;

  @override
  void initState() {
    nameController = TextEditingController(text: widget.user.name);
    phoneController = TextEditingController(text: widget.user.phone);
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
    // final textInputWidth = MediaQuery.of(context).size.width - 20;
    // return MultiBlocListener(
    //   listeners: [
    //     BlocListener<AuthBloc, AuthState>(
    //       listener: (context, state) {
    //         if (state is Loading) {
    //           _showWaitingDialog(context);
    //         } else {
    //           context.pop();
    //           context.pushNamed(Routes.home.name);
    //           // Navigator.pop(context);
    //           // Navigator.pushNamed(context, HomeScreen.route);
    //         }
    //       },
    //     ),
    //     BlocListener<OTPBloc, OTPState>(
    //       listener: (context, state) {
    //         if (state is SendingOTP) {
    //           _showMyDialog(context);
    //         }
    //         if (state is OTPError) {
    //           // Navigator.pop(context);
    //           ScaffoldMessenger.of(context).showSnackBar(
    //             SnackBar(
    //               content: Text(state.error),
    //             ),
    //           );
    //         }
    //
    //         if (state is OPTSent) {
    //           Navigator.pop(context);
    //           Navigator.pushNamed(context, OTPScreen.route,
    //                   arguments: {"phone": phoneController.text, "edit": "1"})
    //               .then((value) {
    //             if (value != null && (value as bool)) {
    //               authBloc.add(
    //                 OnUpdateProfile(
    //                   nameController.value.text,
    //                   phoneController.value.text,
    //                   widget.user.address ?? "0",
    //                 ),
    //               );
    //             }
    //           });
    //         }
    //       },
    //     ),
    //   ],
    //   child: Scaffold(
    //       appBar: AppBar(
    //         automaticallyImplyLeading: true,
    //         elevation: 0,
    //         centerTitle: false,
    //         title: Text(
    //           'edit'.tr(),
    //         ),
    //       ),
    //       body: Center(
    //         child: Column(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           crossAxisAlignment: CrossAxisAlignment.center,
    //           children: [
    //             CircleAvatar(
    //               radius: 50,
    //               backgroundColor: Colors.white,
    //               child: Image.asset(
    //                 'assets/img/logo.png',
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             const SizedBox(
    //               height: 30,
    //             ),
    //             SizedBox(
    //               width: textInputWidth,
    //               child: TextField(
    //                 // enabled: false,
    //                 style: Theme.of(context).textTheme.bodyLarge,
    //                 controller: nameController,
    //                 onChanged: (value) {
    //                   setState(() {
    //                     checkEditEnabled();
    //                   });
    //                 },
    //                 decoration: InputDecoration(
    //                     contentPadding:
    //                         const EdgeInsets.symmetric(horizontal: 10),
    //                     // border: InputBorder.none,
    //                     label: Align(
    //                       alignment: context.locale.languageCode == 'ar'
    //                           ? Alignment.centerRight
    //                           : Alignment.centerLeft,
    //                       child: Padding(
    //                         padding: const EdgeInsets.only(bottom: 18.0),
    //                         child: Text(
    //                           'name'.tr(),
    //                         ),
    //                       ),
    //                     )),
    //               ),
    //             ),
    //             const SizedBox(
    //               height: 10,
    //             ),
    //             Form(
    //               child: SizedBox(
    //                 width: textInputWidth,
    //                 child: TextFormField(
    //                   keyboardType: TextInputType.number,
    //                   enabled: true,
    //                   style: Theme.of(context).textTheme.bodyLarge,
    //                   controller: phoneController,
    //                   onChanged: (value) {
    //                     setState(() {
    //                       checkEditEnabled();
    //                     });
    //                   },
    //                   inputFormatters: <TextInputFormatter>[
    //                     FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
    //                   ],
    //                   maxLength: 10,
    //                   decoration: InputDecoration(
    //                       hintStyle: Theme.of(context).textTheme.bodyLarge,
    //                       contentPadding:
    //                           const EdgeInsets.symmetric(horizontal: 10),
    //                       label: Align(
    //                         alignment: context.locale.languageCode == 'ar'
    //                             ? Alignment.centerRight
    //                             : Alignment.centerLeft,
    //                         child: Padding(
    //                           padding: const EdgeInsets.only(bottom: 18.0),
    //                           child: Text(
    //                             'phone_number'.tr(),
    //                           ),
    //                         ),
    //                       )),
    //                 ),
    //               ),
    //             ),
    //             const SizedBox(
    //               height: 20,
    //             ),
    //             Padding(
    //               padding: const EdgeInsets.all(10.0),
    //               child: MButton(
    //                 activated: widget.enableEdit,
    //                 text: 'accept'.tr(),
    //                 onTap: () {
    //                   if (widget.user.phone == phoneController.text) {
    //                     authBloc.add(
    //                       OnUpdateProfile(
    //                         nameController.value.text,
    //                         phoneController.value.text,
    //                         widget.user.address ?? "0",
    //                       ),
    //                     );
    //                   } else {
    //                     widget.user.phone = phoneController.text;
    //                     otpBloc.sendOTP(widget.user.phone!);
    //                   }
    //                 },
    //               ),
    //             ),
    //           ],
    //         ),
    //       )),
    // );
  }

  Future<void> _showWaitingDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title:
              Text('edit'.tr(), style: Theme.of(context).textTheme.bodyLarge),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(
                      height: 20,
                    ),
                    Text('please_wait'.tr(),
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Column(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(
                      height: 20,
                    ),
                    Text('please_wait'.tr(),
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void checkEditEnabled() {
    if (phoneController.value.text.length != 10) {
      widget.enableEdit = false;
    } else {
      widget.enableEdit = true;
    }
  }
}
