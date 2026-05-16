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
import 'package:market/presentation/login/view_model/send_otp_view_model.dart';
import 'package:market/presentation/login/view_model/update_profile_view_model.dart';
import 'package:market/presentation/widgets/loading_widget.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../../../app/locator.dart';
import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../models/user.dart';
import 'otp_view.dart';

class CompletePhoneView extends StatefulWidget {
  const CompletePhoneView({super.key});

  @override
  State<CompletePhoneView> createState() => _CompletePhoneViewState();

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
            child: CompletePhoneView());
      },
    );
  }
}

class _CompletePhoneViewState extends State<CompletePhoneView> {
  late final TextEditingController phoneController;

  User? user;

  /// بدل widget.enableEdit
  final ValueNotifier<bool> isEnabled = ValueNotifier(false);

  late final String initialPhone;

  @override
  void initState() {
    super.initState();

    user = sl<AuthUtils>().getUser(parser: User.fromJson);

    initialPhone = user?.phone ?? '';

    phoneController = TextEditingController(text: initialPhone);

    phoneController.addListener(_validate);

    _validate();
  }

  void _validate() {
    final currentPhone = phoneController.text.trim();

    final isPhoneValid = currentPhone.length == 10;

    final hasChanged = currentPhone != initialPhone;

    final isValid = isPhoneValid && hasChanged;

    if (isEnabled.value != isValid) {
      isEnabled.value = isValid;
    }
  }

  @override
  void dispose() {
    phoneController.removeListener(_validate);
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
                    resource: state.data!,
                  );
                  if (result == true) {
                    context.pop(true);
                  }
                } else {
                  showErrorToast("something_went_wrong".tr());
                }
                if (state.exception != null) {
                  state.exception?.maybeWhen(
                    orElse: () => showErrorToast("something_went_wrong".tr()),
                    other: (m) => showErrorToast("something_went_wrong".tr()),
                    network: () => showErrorToast("no_connection".tr()),
                  );
                }
              }
            },
          ),
        ],
        child: Scaffold(
          appBar: AppBar(
            title: Text('complete_phone'.tr()),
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
    final newPhone = phoneController.text.trim();

    context.read<SendOtpViewModel>().sendOtp(phone: newPhone);
  }
}
