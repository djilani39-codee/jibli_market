import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:easy_localization/easy_localization.dart' as ea;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/router.dart';
import 'package:market/app/theme.dart';
import 'package:market/core/loast.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/local_data_source/local_data_source.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:market/models/user.dart';
import 'package:market/data/services/auth/auth_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/locator.dart';
import '../../../core/notification.dart';
import '../../../utils/ui/animated_sticky_header/colors.dart';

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
  /// Timestamp of the last user refresh, to avoid re-reading on every
  /// navigation / resume storm.
  DateTime? _lastUserRefresh;

  /// Re-reads the current user (incl. wheel points) from the server.
  ///
  /// Points are added server-side when an order is delivered, but the app
  /// only read them at sign-in, so the profile stayed stale until the user
  /// signed out and back in. Refresh on start and whenever the app returns
  /// to the foreground; the cached value is kept on any failure.
  Future<void> _refreshUser({bool force = false}) async {
    final now = DateTime.now();
    if (!force &&
        _lastUserRefresh != null &&
        now.difference(_lastUserRefresh!) < const Duration(minutes: 1)) {
      return;
    }
    _lastUserRefresh = now;

    final user = sl<AuthUtils>().getUser(parser: User.fromJson);
    if (user == null || user.id == null || user.id!.isEmpty) return;

    try {
      await refreshCurrentUserService(user: user);
    } catch (_) {
      // Offline / server error: keep the cached user (and its points).
    }
  }

  @override
  void initState() {
    NotificationSetUp.init();
    WidgetsBinding.instance.addObserver(this);

    _refreshUser(force: true);

    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshUser();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // The wheel of fortune is reachable from the profile tab only
  // (see ProfileView). No points row is shown in this header, and the wheel
  // no longer auto-opens over other screens.

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: sl<Box>().listenable(
        keys: [LocaleDataKeys.user.name],
      ),
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leadingWidth: double.infinity,
            // toolbarHeight: 100,
            actions: [
              TextButton.icon(
                onPressed: () {
                  final phone = sl<LocalDataSource>().getValue(
                    LocaleDataKeys.admin_phone,
                    defaultValue: null,
                  );
                  if (phone == null) {
                    showErrorToast("something_went_wrong".tr());
                    return;
                  }
                  _makePhoneCall(phone);
                },
                style: TextButton.styleFrom(
                  iconAlignment: IconAlignment.end,
                  backgroundColor: Colors.transparent,
                  foregroundColor: AppTheme.secondaryColor,
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text("help".tr()),
                ),
                icon: Icon(IconlyLight.call),
              ),
              Gap(8),
            ],
            leading: widget.shell.currentIndex == 2
                ? null
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/img/logo.png',
                        // height: 45,
                      ),
                      ValueListenableBuilder(
                          valueListenable: sl<Box>().listenable(
                            keys: [
                              LocaleDataKeys.user.name,
                              LocaleDataKeys.wheel_of_fortune.name,
                            ],
                          ),
                          builder: (context, value, child) {
                            final user = sl<AuthUtils>().getUser(
                              parser: User.fromJson,
                            );
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if ((user?.name?.isNotEmpty ?? false))
                                  Text(
                                    user?.name ?? '',
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 16.sp,
                                    ),
                                  )
                                else
                                  GestureDetector(
                                    onTap: () => context
                                        .pushNamed(Routes.editProfile.name),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "edit_profile".tr(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                        const SizedBox(width: 5),
                                        Icon(
                                          IconlyLight.edit,
                                          size: 18,
                                          color: scheme.primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                // Wheel of fortune lives in the profile tab
                                // only; nothing wheel-related is shown here.
                              ],
                            );
                          })
                    ],
                  ),
          ),
          body: widget.shell,
          extendBody: true,
          bottomNavigationBar: Builder(builder: (context) {
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                      FirebaseMessaging.instance.getToken().then(
                        (value) {
                          print(value);
                        },
                      );
                      widget.shell.goBranch(index);
                    },
                    // elevation: 0,
                  ),
                  Container(
                    height: 15,
                    color: Theme.of(context).primaryColor,
                  )
                ],
              ),
            );
          }),
        );
      },
    );
  }

// @override
// void dispose() {
//   WidgetsBinding.instance.removeObserver(this);
//   super.dispose();
// }
}

Future<void> _makePhoneCall(String phone) async {
  final Uri uri = Uri(
    scheme: 'tel',
    path: phone,
  );
  await launchUrl(uri);
}
