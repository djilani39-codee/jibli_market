import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/theme/extension.dart';

import '../../app/locator.dart';
import '../../app/router.dart';
import '../../data/local_data_source/local_data_source.dart';
import '../../data/local_data_source/locale_data_keys.dart';
import 'animated_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  static const route = '/OnboardingScreen';

  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController pageController;

  @override
  void initState() {
    sl<LocalDataSource>().setValue(LocaleDataKeys.isShowSplash, true);
    pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: PageView(
            controller: pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              Slide(
                  hero: Image.asset('assets/img/markets.jpg'),
                  subtitle: 'slide1'.tr(),
                  onNext: nextPage),
              Slide(
                  hero: Image.asset("assets/img/orders.jpg"),
                  subtitle: 'slide2'.tr(),
                  onNext: nextPage),
              Slide(
                hero: Image.asset("assets/img/wheel.jpg"),
                subtitle: 'slide3'.tr(),
                onNext: () async {
                  context.goNamed(Routes.login.name);
                },
              ),
            ]),
      ),
    );
  }

  Future<void> nextPage() async {
    pageController.nextPage(
        duration: const Duration(milliseconds: 200), curve: Curves.ease);
  }
}

class Slide extends StatelessWidget {
  final Widget hero;
  final String subtitle;
  final VoidCallback onNext;

  const Slide({
    Key? key,
    required this.hero,
    required this.subtitle,
    required this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          height: context.height / 2,
          child: hero,
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 35,
              ),
              ProgressButton(onNext: onNext),
            ],
          ),
        ),
        GestureDetector(
          onTap: onNext,
          child: Text(
            'next'.tr(),
          ),
        ),
        const SizedBox(
          height: 4,
        )
      ],
    );
  }
}

class ProgressButton extends StatelessWidget {
  final VoidCallback onNext;

  const ProgressButton({
    Key? key,
    required this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 75,
      height: 75,
      child: Stack(children: [
        AnimatedIndicator(
          duration: const Duration(seconds: 10),
          size: 75,
          callback: onNext,
          color: Theme.of(context).primaryColor,
        ),
        Center(
          child: GestureDetector(
            onTap: onNext,
            child: Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99),
                color: Theme.of(context).primaryColor,
              ),
              child: const Center(
                  child: Icon(
                Icons.arrow_forward_ios_outlined,
                color: Colors.white,
              )),
            ),
          ),
        )
      ]),
    );
  }
}
