import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/application/auth_bloc/auth_bloc.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/core/loast.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/presentation/widgets/loading_widget.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../../../app/locator.dart';
import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../models/user.dart';
import '../../../login/otp_view.dart';
import '../../../login/view_model/send_otp_view_model.dart';
import '../../../login/view_model/update_profile_view_model.dart';

// class EditProfile extends StatefulWidget {
//   bool enableEdit = false;
//
//   EditProfile({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   State<EditProfile> createState() => _EditProfileState();
// }
//
// class _EditProfileState extends State<EditProfile> {
//   late TextEditingController nameController;
//
//   late TextEditingController phoneController;
//   late User? user;
//
//   @override
//   void initState() {
//     user = sl<AuthUtils>().getUser(parser: User.fromJson);
//     nameController = TextEditingController(text: user?.name);
//     phoneController = TextEditingController(text: user?.phone);
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => SendOtpViewModel(),
//       child: MultiBlocListener(
//           listeners: [
//             BlocListener<SendOtpViewModel, BaseState>(
//               listener: (context, state) {},
//             )
//             // BlocListener<AuthBloc, AuthState>(
//             //   listener: (context, state) {
//             //     if (state is Loading) {
//             //       _showWaitingDialog(context);
//             //     } else {
//             //       context.pop();
//             //       context.pushNamed(Routes.home.name);
//             //       // Navigator.pop(context);
//             //       // Navigator.pushNamed(context, HomeScreen.route);
//             //     }
//             //   },
//             // ),
//             // BlocListener<OTPBloc, OTPState>(
//             //   listener: (context, state) {
//             //     if (state is SendingOTP) {
//             //       _showMyDialog(context);
//             //     }
//             //     if (state is OTPError) {
//             //       // Navigator.pop(context);
//             //       ScaffoldMessenger.of(context).showSnackBar(
//             //         SnackBar(
//             //           content: Text(state.error),
//             //         ),
//             //       );
//             //     }
//             //
//             //     if (state is OPTSent) {
//             //       Navigator.pop(context);
//             //       Navigator.pushNamed(context, OTPScreen.route,
//             //               arguments: {"phone": phoneController.text, "edit": "1"})
//             //           .then((value) {
//             //         if (value != null && (value as bool)) {
//             //           authBloc.add(
//             //             OnUpdateProfile(
//             //               nameController.value.text,
//             //               phoneController.value.text,
//             //               widget.user.address ?? "0",
//             //             ),
//             //           );
//             //         }
//             //       });
//             //     }
//             //   },
//             // ),
//           ],
//           child: Scaffold(
//             appBar: AppBar(
//               centerTitle: false,
//               title: Text(
//                 'edit'.tr(),
//               ),
//             ),
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   CircleAvatar(
//                     radius: 50,
//                     backgroundColor: Colors.white,
//                     child: Image.asset(
//                       'assets/img/logo.png',
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 30,
//                   ),
//                   TextField(
//                     // enabled: false,
//                     style: Theme.of(context).textTheme.bodyLarge,
//                     controller: nameController,
//                     onChanged: (value) {
//                       setState(() {
//                         checkEditEnabled();
//                       });
//                     },
//                     decoration: InputDecoration(
//                         contentPadding:
//                             const EdgeInsets.symmetric(horizontal: 10),
//                         // border: InputBorder.none,
//                         label: Align(
//                           alignment: context.locale.languageCode == 'ar'
//                               ? Alignment.centerRight
//                               : Alignment.centerLeft,
//                           child: Padding(
//                             padding: const EdgeInsets.only(bottom: 18.0),
//                             child: Text(
//                               'name'.tr(),
//                             ),
//                           ),
//                         )),
//                   ),
//                   Gap(10),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Form(
//                     child: TextFormField(
//                       keyboardType: TextInputType.number,
//                       enabled: true,
//                       style: Theme.of(context).textTheme.bodyLarge,
//                       controller: phoneController,
//                       onChanged: (value) {
//                         setState(() {
//                           checkEditEnabled();
//                         });
//                       },
//                       inputFormatters: <TextInputFormatter>[
//                         FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
//                       ],
//                       maxLength: 10,
//                       decoration: InputDecoration(
//                           hintStyle: Theme.of(context).textTheme.bodyLarge,
//                           contentPadding:
//                               const EdgeInsets.symmetric(horizontal: 10),
//                           label: Align(
//                             alignment: context.locale.languageCode == 'ar'
//                                 ? Alignment.centerRight
//                                 : Alignment.centerLeft,
//                             child: Padding(
//                               padding: const EdgeInsets.only(bottom: 18.0),
//                               child: Text(
//                                 'phone_number'.tr(),
//                               ),
//                             ),
//                           )),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: TextButton(
//                         onPressed: widget.enableEdit
//                             ? () {
//                                 if (user?.phone?.trim() ==
//                                     phoneController.text) {}
//                               }
//                             : null,
//                         child: BlocBuilder<SendOtpViewModel, BaseState>(
//                           builder: (context, state) {
//                             if (state.isLoading) {
//                               return LoadingWidget();
//                             }
//                             return Text('save'.tr());
//                           },
//                         ),
//                         // onTap: () {
//                         // if (widget.user.phone == phoneController.text) {
//                         //   authBloc.add(
//                         //     OnUpdateProfile(
//                         //       nameController.value.text,
//                         //       phoneController.value.text,
//                         //       widget.user.address ?? "0",
//                         //     ),
//                         //   );
//                         // } else {
//                         //   widget.user.phone = phoneController.text;
//                         //   otpBloc.sendOTP(widget.user.phone!);
//                         // }
//                         // },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               // )
//             ),
//           )),
//     );
//   }
//
//   Future<void> _showWaitingDialog(BuildContext context) async {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: false, // user must tap button!
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title:
//               Text('edit'.tr(), style: Theme.of(context).textTheme.bodyLarge),
//           content: SingleChildScrollView(
//             child: ListBody(
//               children: <Widget>[
//                 Column(
//                   children: [
//                     const CircularProgressIndicator(),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     Text('please_wait'.tr(),
//                         style: Theme.of(context).textTheme.bodyMedium),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Future<void> _showMyDialog(BuildContext context) async {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: false, // user must tap button!
//       builder: (BuildContext context) {
//         return AlertDialog(
//           content: SingleChildScrollView(
//             child: ListBody(
//               children: <Widget>[
//                 Column(
//                   children: [
//                     const CircularProgressIndicator(),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     Text('please_wait'.tr(),
//                         style: Theme.of(context).textTheme.bodyMedium),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   void checkEditEnabled() {
//     if (phoneController.value.text.length != 10) {
//       widget.enableEdit = false;
//     } else {
//       widget.enableEdit = true;
//     }
//   }
// }
class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();

  static Future<T?> open<T>({
    required BuildContext context,
    bool isScrollControlled = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      builder: (_) {
        return ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            child: EditProfileView());
      },
    );
  }
}

class _EditProfileViewState extends State<EditProfileView> {
  late final TextEditingController nameController;
  late final TextEditingController phoneController;

  User? user;

  /// بدل widget.enableEdit
  final ValueNotifier<bool> isEnabled = ValueNotifier(false);

  late final String initialName;
  late final String initialPhone;

  @override
  void initState() {
    super.initState();

    user = sl<AuthUtils>().getUser(parser: User.fromJson);

    initialName = user?.name ?? '';
    initialPhone = user?.phone ?? '';

    nameController = TextEditingController(text: initialName);
    phoneController = TextEditingController(text: initialPhone);

    phoneController.addListener(_validate);
    nameController.addListener(_validate);

    _validate();
  }

  void _validate() {
    final currentName = nameController.text.trim();
    final currentPhone = phoneController.text.trim();

    final isPhoneValid = currentPhone.length == 10;
    final isNameValid = currentName.isNotEmpty;

    final hasChanged =
        currentName != initialName || currentPhone != initialPhone;

    final isValid = isPhoneValid && isNameValid && hasChanged;

    if (isEnabled.value != isValid) {
      isEnabled.value = isValid;
    }
  }

  @override
  void dispose() {
    nameController.removeListener(_validate);
    phoneController.removeListener(_validate);
    nameController.dispose();
    phoneController.dispose();
    isEnabled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SendOtpViewModel()),
        BlocProvider(create: (context) => UpdateProfileVM()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<SendOtpViewModel, BaseState<OtpResource>>(
            listener: (context, state) async {
              if (state.isSuccess) {
                if (state.data?.success ?? false) {
                  showSuccessToast("code_sent_successfully".tr());
                  final result = await OtpView.open(
                    context: context,
                    phone: phoneController.text,
                    name: nameController.text,
                    resource: state.data!,
                  );
                  if (result == true) {
                    context.pop(true);
                  }
                } else {
                  showErrorToast("something_went_wrong".tr());
                }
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
          BlocListener<UpdateProfileVM, BaseState>(listener: (context, state) {
            if (state.isSuccess) {
              showSuccessToast("profile_updated_succefully".tr());
              context.pop();
            }
            if (state.exception != null) {
              state.exception?.maybeWhen(
                orElse: () => showErrorToast("something_went_wrong".tr()),
                other: (m) => showErrorToast("something_went_wrong".tr()),
                network: () => showErrorToast("no_connection".tr()),
              );
            }
          })
        ],
        child: Scaffold(
          appBar: AppBar(
            title: Text('edit'.tr()),
          ),
          body: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverFillRemaining(
                        child: Column(
                          children: [
                            Spacer(),
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.white,
                              child: Image.asset('assets/img/logo.png'),
                            ),
                            const SizedBox(height: 30),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                children: [
                                  _buildNameField(context),
                                  const SizedBox(height: 16),
                                  _buildPhoneField(context),
                                ],
                              ),
                            ),
                            Spacer()
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: isEnabled,
                  builder: (context, enabled, _) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: BlocBuilder<SendOtpViewModel, BaseState>(
                          builder: (context, state) {
                            return ElevatedButton(
                              onPressed:
                                  enabled ? () => _onSubmit(context) : null,
                              child: state.isLoading
                                  ? LoadingWidget(
                                      color: AppTheme.secondaryColor,
                                    )
                                  : Text('save'.tr()),
                            );
                          },
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// =========================
  /// Widgets
  /// =========================

  Widget _buildNameField(BuildContext context) {
    return TextField(
      controller: nameController,
      decoration: InputDecoration(
        labelText: 'name'.tr(),
      ),
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
    );
  }

  Widget _buildPhoneField(BuildContext context) {
    return TextField(
      controller: phoneController,
      keyboardType: TextInputType.number,
      maxLength: 10,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      decoration: InputDecoration(
        labelText: 'phone_number'.tr(),
      ),
    );
  }

  /// =========================
  /// Actions
  /// =========================

  void _onSubmit(BuildContext context) {
    final currentPhone = user?.phone?.trim();
    final newPhone = phoneController.text.trim();

    if (currentPhone == newPhone) {
      final user = sl<AuthUtils>().getUser(parser: User.fromJson);
      final newUser = user?.copyWith(
        name: nameController.text,
      );
      if (newUser != null) {
        context.read<UpdateProfileVM>().update(request: newUser);
      }
    } else {
      context.read<SendOtpViewModel>().sendOtp(phone: newPhone);
    }
  }
}
