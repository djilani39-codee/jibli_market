import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/utils/ui/mbutton.dart';

import '../../app/router.dart';


class SplashScreen extends StatefulHookWidget {
  static const route = '/SplashScreen';

  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  bool get mounted => true;

  @override
  Widget build(BuildContext context) {
    AnimationController controller =
        useAnimationController(duration: const Duration(milliseconds: 900));

    Animation<double> scale =
        Tween<double>(begin: 0.4, end: 1.0).animate(controller);
    controller.forward();

    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          automaticallyImplyLeading: false,
          actions: [
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 10),
            //   child: IconButton(
            //       onPressed: () async {
            //         await DefaultCacheManager().emptyCache();
            //         authBloc.add(CheckSignedUser());
            //       },
            //       icon: const Icon(
            //         Icons.refresh,
            //         color: Colors.white,
            //       )),
            // )
          ]),
      // body: BlocConsumer<AuthBloc, AuthState>(
      //   listener: (context, state) async {
      //     if (state is Authenticated) {
      //       context.goNamed(Routes.home.name);
      //       // Navigator.pushNamedAndRemoveUntil(
      //       //     context, HomeScreen.route, (_) => false);
      //     } else if (state is AuthError || state is UnAuthenticated) {
      //       await Future.delayed(const Duration(seconds: 2), () {
      //         context.pushReplacementNamed(Routes.onboarding.path,
      //             extra: false);
      //       }
      //           // Navigator.pushNamedAndRemoveUntil(
      //           //     context, OnboardingScreen.route, (_) => false),
      //           );
      //     }
      //   },
      //   builder: (context, state) {
      //     if (state is AuthError) {
      //       return Padding(
      //         padding: const EdgeInsets.all(10.0),
      //         child: Center(
      //           child: Column(
      //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //             crossAxisAlignment: CrossAxisAlignment.center,
      //             children: [
      //               Image.asset(
      //                 'assets/img/logo_red_bg.png',
      //                 width: context.width / 1.5,
      //               ),
      //               MButton(
      //                   bordered: true,
      //                   onTap: () => Navigator.pushNamedAndRemoveUntil(
      //                       context, SplashScreen.route, (route) => false),
      //                   text: 'reload'.tr())
      //             ],
      //           ),
      //         ),
      //       );
      //     } else {
      //       return Padding(
      //         padding: const EdgeInsets.all(10.0),
      //         child: ScaleTransition(
      //           scale: scale,
      //           child: Center(
      //             child: Image.asset(
      //               'assets/img/logo_red_bg.png',
      //               width: context.width / 1.5,
      //             ),
      //           ),
      //         ),
      //       );
      //     }
      //   },
      // ),
    );
  }
}
