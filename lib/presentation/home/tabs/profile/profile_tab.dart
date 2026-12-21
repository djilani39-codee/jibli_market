import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/application/auth_bloc/auth_bloc.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:market/models/wheel_state.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../../../../main.dart';
import '../../../../../utils/ui/animated_sticky_header/colors.dart';
import '../../../../app/locator.dart';
import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../models/user.dart';
import 'edit_profile.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // Points are refreshed from the server by the shell (MainView) at start
  // and on app resume, then written to the user box this tab listens to —
  // so they update here without a re-login and without a network call here.
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ListenableBuilder(
            listenable:
                sl<Box>().listenable(keys: [LocaleDataKeys.user.name]),
            builder: (context, child) {
              final user = sl<AuthUtils>().getUser(parser: User.fromJson);
              return Column(
                children: [
                  ListTile(
                    title: Text(
                      'user_name'.tr(),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    subtitle: Text(
                      user?.name ?? 'unknown'.tr(),
                      textAlign: TextAlign.start,
                    ),
                    leading: const Icon(
                      IconlyBroken.profile,
                      size: 30,
                    ),
                    trailing: (user?.name?.isEmpty ?? false)
                        ? InkWell(
                            onTap: () => Navigator.of(context)
                                .pushNamed('/EditProfile', arguments: user),
                            child: Text(
                              'edit'.tr(),
                              textAlign: TextAlign.start,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context).primaryColor,
                                  ),
                            ),
                          )
                        : null,
                  ),
                  ListTile(
                    title: Text(
                      'email'.tr(),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    subtitle: Text(
                      user?.email ?? "",
                      textAlign: TextAlign.start,
                    ),
                    leading: const Icon(
                      IconlyBroken.paper,
                      size: 30,
                    ),
                  ),
                  ListTile(
                    title: Text(
                      'phone_number'.tr(),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    subtitle: Text(
                      user?.phone ?? 'unknown'.tr(),
                      textAlign: TextAlign.start,
                    ),
                    leading: const Icon(
                      IconlyBroken.call,
                      size: 30,
                    ),
                    trailing: (user?.phone?.isEmpty ?? false)
                        ? InkWell(
                            onTap: () => Navigator.of(context)
                                .pushNamed('/EditProfile', arguments: user),
                            child: Text(
                              'edit'.tr(),
                              textAlign: TextAlign.start,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context).primaryColor,
                                  ),
                            ),
                          )
                        : null,
                  ),
                ],
              );
            }),
        ListenableBuilder(
            listenable: sl<Box>().listenable(keys: [
              LocaleDataKeys.user.name,
              LocaleDataKeys.wheel_of_fortune.name,
            ]),
            builder: (context, _) {
              final wheelRaw = sl<Box>().get(
                LocaleDataKeys.wheel_of_fortune.name,
                defaultValue: null,
              );
              if (wheelRaw == null) return const SizedBox.shrink();
              final wheelState = WheelState.fromJson(wheelRaw);
              if (!wheelState.active) return const SizedBox.shrink();
              final user = sl<AuthUtils>().getUser(parser: User.fromJson);
              final points = int.tryParse(user?.address ?? "0") ?? 0;
              final threshold = (wheelState.points).toInt();
              return ListTile(
                title: Text(
                  'points'.tr(),
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                subtitle: Text(
                  '$points / $threshold\nكل طلب مُسلَّم (غير عروض) = +70 نقطة',
                  textAlign: TextAlign.start,
                ),
                leading: const Icon(
                  Icons.stars_outlined,
                  size: 30,
                ),
                trailing: const Icon(
                  Icons.casino_outlined,
                  size: 22,
                  color: Colors.grey,
                ),
                onTap: () => context.pushNamed(Routes.wheel.name),
              );
            }),
        const SizedBox(
          height: 50,
        ),
        MButton(
            text: 'edit_account'.tr(),
            onTap: () => EditProfileView.open(context: context)
            // context.pushNamed(Routes.editProfile.name),
            ),
        const SizedBox(
          height: 10,
        ),
        MButton(
          text: 'sign_out'.tr(),
          onTap: () {
            sl<AuthUtils>()
                .signOut()
                .then((value) => context.goNamed(Routes.login.name));
          },
        ),
        const SizedBox(
          height: 50,
        ),
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ActionChip(
                onPressed: () {
                  context.setLocale(const Locale('ar'));
                },
                padding: const EdgeInsets.symmetric(horizontal: 5),
                backgroundColor: context.locale == const Locale('ar')
                    ? AppTheme.secondaryColor
                    : Colors.grey.shade100,
                side: context.locale == const Locale('ar')
                    ? BorderSide(color: AppTheme.secondaryColor, width: 1)
                    : const BorderSide(color: Colors.black87, width: 1),
                label: Text(
                  'العربية',
                  style: TextStyle(
                      color: context.locale == const Locale('ar')
                          ? AppTheme.secondaryColor
                          : Colors.black87),
                ),
              ),
              const SizedBox(width: 5),
              ActionChip(
                onPressed: () {
                  context.setLocale(const Locale('fr'));
                },
                padding: const EdgeInsets.symmetric(horizontal: 5),
                backgroundColor: context.locale == const Locale('fr')
                    ? AppTheme.secondaryColor
                    : Colors.grey.shade100,
                side: context.locale == const Locale('fr')
                    ? BorderSide(color: AppTheme.secondaryColor, width: 1)
                    : const BorderSide(color: Colors.black87, width: 1),
                label: Text(
                  'française',
                  style: TextStyle(
                      color: context.locale == const Locale('fr')
                          ? AppTheme.secondaryColor
                          : Colors.black87),
                ),
              ),
              const SizedBox(width: 5),
              ActionChip(
                onPressed: () {
                  context.setLocale(const Locale('en'));
                },
                padding: const EdgeInsets.symmetric(horizontal: 5),
                backgroundColor: context.locale == const Locale('en')
                    ? AppTheme.secondaryColor
                    : Colors.grey.shade100,
                side: context.locale == const Locale('en')
                    ? BorderSide(color: AppTheme.secondaryColor, width: 1)
                    : const BorderSide(color: Colors.black87, width: 1),
                label: Text(
                  'English',
                  style: TextStyle(
                      color: context.locale == const Locale('en')
                          ? AppTheme.secondaryColor
                          : Colors.black87),
                ),
              ),
            ],
          ),
        ),
        // Directionality(
        //   textDirection: TextDirection.rtl,
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     crossAxisAlignment: CrossAxisAlignment.center,
        //     children: [
        //       ActionChip(
        //         onPressed: () {
        //           context.setLocale(const Locale('ar'));
        //         },
        //         padding: const EdgeInsets.symmetric(horizontal: 5),
        //         backgroundColor: context.locale == const Locale('ar')
        //             ? Theme.of(context).primaryColor
        //             : Colors.grey.shade100,
        //         side: context.locale == const Locale('ar')
        //             ? BorderSide(color: scheme.primary, width: 1)
        //             : const BorderSide(color: Colors.black87, width: 1),
        //         label: Text(
        //           'العربية',
        //           style: TextStyle(
        //               color: context.locale == const Locale('ar')
        //                   ? Colors.white
        //                   : Colors.black87),
        //         ),
        //       ),
        //       const SizedBox(width: 5),
        //       ActionChip(
        //         onPressed: () {
        //           context.setLocale(const Locale('fr'));
        //         },
        //         padding: const EdgeInsets.symmetric(horizontal: 5),
        //         backgroundColor: context.locale == const Locale('fr')
        //             ? Theme.of(context).primaryColor
        //             : Colors.grey.shade100,
        //         side: context.locale == const Locale('fr')
        //             ? BorderSide(color: scheme.primary, width: 1)
        //             : const BorderSide(color: Colors.black87, width: 1),
        //         label: Text(
        //           'française',
        //           style: TextStyle(
        //               color: context.locale == const Locale('fr')
        //                   ? Colors.white
        //                   : Colors.black87),
        //         ),
        //       ),
        //       const SizedBox(width: 5),
        //       ActionChip(
        //         onPressed: () {
        //           context.setLocale(const Locale('en'));
        //         },
        //         padding: const EdgeInsets.symmetric(horizontal: 5),
        //         backgroundColor: context.locale == const Locale('en')
        //             ? Theme.of(context).primaryColor
        //             : Colors.grey.shade100,
        //         side: context.locale == const Locale('en')
        //             ? BorderSide(color: scheme.primary, width: 1)
        //             : const BorderSide(color: Colors.black87, width: 1),
        //         label: Text(
        //           'English',
        //           style: TextStyle(
        //               color: context.locale == const Locale('en')
        //                   ? Colors.white
        //                   : Colors.black87),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
