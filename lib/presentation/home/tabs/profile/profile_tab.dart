import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/application/auth_bloc/auth_bloc.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../../../../main.dart';
import '../../../../../utils/ui/animated_sticky_header/colors.dart';
import '../../../../app/router.dart';
import '../../../../models/user.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return SizedBox();
    // return BlocConsumer<AuthBloc, AuthState>(
    //   listener: (context, state) {
    //     if (state is UnAuthenticated || state is Error) {
    //       RestartWidget.restartApp(context);
    //     }
    //   },
    //   builder: (context, state) {
    //     if (state is Authenticated) {
    //       return _buildProfileSection(state.user);
    //     } else if (state is Updated) {
    //       return _buildProfileSection(state.user);
    //     } else {
    //       return const SizedBox();
    //     }
    //   },
    // );
  }

  Widget _buildProfileSection(User user) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListTile(
            title: Text(
              'user_name'.tr(),
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            subtitle: Text(
              user.name ?? 'unknown'.tr(),
              textAlign: TextAlign.start,
            ),
            leading: const Icon(
              IconlyBroken.profile,
              size: 30,
            ),
            trailing: (user.name == null || (user.name?.isEmpty ?? false))
                ? InkWell(
                    onTap: () => Navigator.of(context)
                        .pushNamed('/EditProfile', arguments: user),
                    child: Text(
                      'edit'.tr(),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
              user.email!,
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
              user.phone ?? 'unknown'.tr(),
              textAlign: TextAlign.start,
            ),
            leading: const Icon(
              IconlyBroken.call,
              size: 30,
            ),
            trailing: (user.phone == null || (user.phone?.isEmpty ?? false))
                ? InkWell(
                    onTap: () => Navigator.of(context)
                        .pushNamed('/EditProfile', arguments: user),
                    child: Text(
                      'edit'.tr(),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).primaryColor,
                          ),
                    ),
                  )
                : null,
          ),
          const SizedBox(
            height: 50,
          ),
          MButton(
            text: 'edit_account'.tr(),
            onTap: () => context.pushNamed(
              Routes.editProfile.name,
              extra: user,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          MButton(
            text: 'sign_out'.tr(),
            onTap: () {
              // context.read<AuthBloc>().add(SignOutRequested());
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
                      ? Theme.of(context).primaryColor
                      : Colors.grey.shade100,
                  side: context.locale == const Locale('ar')
                      ? BorderSide(color: scheme.primary, width: 1)
                      : const BorderSide(color: Colors.black87, width: 1),
                  label: Text(
                    'العربية',
                    style: TextStyle(
                        color: context.locale == const Locale('ar')
                            ? Colors.white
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
                      ? Theme.of(context).primaryColor
                      : Colors.grey.shade100,
                  side: context.locale == const Locale('fr')
                      ? BorderSide(color: scheme.primary, width: 1)
                      : const BorderSide(color: Colors.black87, width: 1),
                  label: Text(
                    'française',
                    style: TextStyle(
                        color: context.locale == const Locale('fr')
                            ? Colors.white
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
                      ? Theme.of(context).primaryColor
                      : Colors.grey.shade100,
                  side: context.locale == const Locale('en')
                      ? BorderSide(color: scheme.primary, width: 1)
                      : const BorderSide(color: Colors.black87, width: 1),
                  label: Text(
                    'English',
                    style: TextStyle(
                        color: context.locale == const Locale('en')
                            ? Colors.white
                            : Colors.black87),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
