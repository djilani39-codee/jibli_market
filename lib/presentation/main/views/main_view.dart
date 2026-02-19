import 'dart:io';

import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:iconly/iconly.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/locator.dart';
import '../../../app/theme.dart';

class MainView extends StatefulWidget {
  MainView({required this.shell, super.key}) {
    navigationShell = shell;
  }

  final StatefulNavigationShell shell;

  static StatefulNavigationShell? navigationShell;

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    // sl<SettingsRepository>().getSettings();
    // sl<BarnsRepository>().getOwnBarn();
    // sl<AuthRepository>().refreshUser();
    // sl<BarnsRepository>().updateLang(
    //     lang: sl<SharedPreferences>()
    //             .getString("locale")
    //             ?.toLocale()
    //             .languageCode ??
    //         "ar");
    // sl<UpdatesViewModel>().checkUpdates();
    // WidgetsBinding.instance.addObserver(this);
    // _checkNotificationStatus();
  }

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: sl<Box>().listenable(
        keys: [LocaleDataKeys.user.name],
      ),
      builder: (context, value, child) {
        return Scaffold(
          // appBar: AppBar(
          //   toolbarHeight: isTester ? 30.h : 0,
          //   title: Text("${"active_test_mode".tr(context: context)}🟢",
          //       style: TextStyle(
          //         fontSize: 13.sp,
          //         fontWeight: FontWeight.w500,
          //       )),
          // ),
          body: widget.shell,
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Divider(
                height: 0.5,
                thickness: 0.5,
                color: AppTheme.textGrey,
              ),
              const Gap(10),
              CircleNavBar(
                activeIcons: const [
                  Icon(
                    IconlyBold.bag_2,
                    color: Colors.white,
                  ),
                  Icon(
                    IconlyBold.home,
                    color: Colors.white,
                  ),
                  Icon(
                    IconlyBold.profile,
                    color: Colors.white,
                  ),
                ],
                inactiveIcons: const [
                  Icon(
                    IconlyLight.bag_2,
                    color: Colors.white,
                  ),
                  Icon(
                    IconlyLight.home,
                    color: Colors.white,
                  ),
                  Icon(
                    IconlyLight.profile,
                    color: Colors.white,
                  ),
                ],
                color: Theme.of(context).primaryColor,
                shadowColor: Theme.of(context).primaryColor,
                height: 60,
                circleWidth: 60,
                activeIndex: widget.shell.currentIndex,
                onTap: (index) {
                  widget.shell.goBranch(index);
                },
                elevation: 0,
              ),
              const Gap(5),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
