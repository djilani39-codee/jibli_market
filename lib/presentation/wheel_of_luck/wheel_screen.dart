import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/data/local_data_source/discount_local_data_source.dart';
import 'package:market/presentation/login/view_model/update_profile_view_model.dart';
import 'package:market/presentation/wheel_of_luck/roll_button.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';

import '../../app/application/discount_bloc/discount_bloc.dart';
import '../../app/infrastructure/repositories/settings_repository.dart';
import '../../app/locator.dart';
import '../../app/theme/text_styles.dart';
import '../../core/helpers/base_state.dart';
import '../../data/local_data_source/auth_data_source.dart';
import '../../data/local_data_source/local_data_source.dart';
import '../../data/local_data_source/locale_data_keys.dart';
import '../../models/user.dart';
import '../../models/wheel_state.dart';
import '../home/views/home_screen.dart';
import 'constants.dart';

const colors = [
  Colors.green,
  Colors.blue,
  Colors.pink,
  Colors.red,
  Colors.deepPurple,
  Colors.deepOrange,
  Colors.white,
  Colors.teal,
];

class WheelScreen extends HookWidget {
  WheelScreen({super.key});

  final ConfettiController _controllerCenter =
      ConfettiController(duration: const Duration(seconds: 10));

  final giftIndex = roll(Constants.fortuneValues.length);

  Path drawStar(Size size) {
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }

  @override
  Widget build(BuildContext context) {
    final selected = useStreamController<int>();

    final selectedIndex = useStream(selected.stream, initialData: 0).data ?? 0;

    final isAnimating = useState(false);
    // context.read<DiscountBloc>().add(OnCheckDiscount());

    return BlocProvider(
      create: (context) => UpdateProfileVM(),
      child: BlocListener<UpdateProfileVM, BaseState>(
        listener: (context, state) {
          // if (state.isSuccess) {
          //   Future.delayed(const Duration(seconds: 1), () {
          //     if (!context.mounted) return;
          //     context.pop();
          //   });
          // }
        },
        child: Builder(builder: (context) {
          return Scaffold(
            body: Stack(
              children: [
                Image.asset(
                  'assets/img/bg.png',
                  fit: BoxFit.cover,
                  height: context.height,
                  width: context.width,
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: _buildTheWheel(
                      selected.stream,
                      isAnimating,
                      context,
                    ),
                  ),
                ),
                // BlocBuilder<DiscountBloc, DiscountState>(builder: (context, state) {
                //   return Positioned(
                //     bottom: 30,
                //     left: 10,
                //     right: 10,
                //     child: !isAnimating.value
                //         ? Padding(
                //       padding: const EdgeInsets.symmetric(vertical: 20),
                //       child: RollButtonWithPreview(
                //         selected: selectedIndex,
                //         items: Constants.fortuneValues
                //             .map((e) => e.title!)
                //             .toList(),
                //         onPressed: () {
                //           if (state.hasDiscount && state.reward != null) {
                //             // Navigator.pushNamedAndRemoveUntil(
                //             //     context, HomeScreen.route, (route) => false);
                //           } else {
                //             selected.add(giftIndex);
                //           }
                //         },
                //       ),
                //     )
                //         : const SizedBox(),
                //   );
                // }),
                Positioned(
                  bottom: 30,
                  left: 10,
                  right: 10,
                  child: !isAnimating.value
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: RollButtonWithPreview(
                            selected: selectedIndex,
                            items: Constants.fortuneValues
                                .map((e) => e.title!)
                                .toList(),
                            onPressed: () {
                              selected.add(giftIndex);
                            },
                          ),
                        )
                      : const SizedBox(),
                ),

                ConfettiWidget(
                  confettiController: _controllerCenter,
                  blastDirectionality: BlastDirectionality.explosive,
                  blastDirection: pi,
                  particleDrag: 0.05,
                  emissionFrequency: 0.05,
                  numberOfParticles: 40,
                  gravity: 0.05,
                  shouldLoop: false,
                  colors: colors,
                  strokeWidth: 0,
                  strokeColor: Colors.white,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTheWheel(
    Stream<int> stream,
    ValueNotifier<bool> isAnimating,
    BuildContext context,
  ) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(
          'assets/img/spin_wheel.png',
          fit: BoxFit.cover,
          width: context.width,
        ),
        Padding(
          padding: const EdgeInsets.all(21.0),
          child: FortuneWheel(
            animateFirst: false,
            alignment: Alignment.bottomCenter,
            selected: stream,
            onAnimationStart: () {
              isAnimating.value = true;
              final user = sl<AuthUtils>().getUser(parser: User.fromJson);
              final data = sl<LocalDataSource>().getValue(
                  LocaleDataKeys.wheel_of_fortune,
                  defaultValue: null);

              if (data == null || user == null) return;

              final wheelState = WheelState.fromJson(data);
              final newUser = user.copyWith(
                  address: (int.parse(user.address ?? "0") - wheelState.points)
                      .toString());
              context.read<UpdateProfileVM>().update(request: newUser);
              _saveRewards();

              // context.read<AuthBloc>().add(OnUpdateProfile(
              //       user.name!,
              //       user.phone!,
              //       (int.parse(user.address ?? "0") -
              //               sl<SettingsRepository>()
              //                   .wheelState
              //                   .value!
              //                   .points)
              //           .toString(),
              //     ));
              // context.read<DiscountBloc>().add(OnSaveDiscount(
              //       Constants.fortuneValues[giftIndex],
              //       context.read<DiscountBloc>().state.points,
              //     ));
            },
            onAnimationEnd: () async {
              giftIndex != 1 ? _controllerCenter.play() : null;
              _showDialog(context, giftIndex);
            },
            indicators: const [
              FortuneIndicator(
                alignment: Alignment.center,
                child: TriangleIndicator(
                  color: Colors.white,
                ),
              ),
            ],
            items: [
              for (var i = 0; i < Constants.fortuneValues.length; i++)
                FortuneItem(
                  style: FortuneItemStyle(
                    color: colors[i],
                    borderColor: Colors.white,
                    borderWidth: 2,
                  ),
                  child: Text(
                    Constants.fortuneValues[i].title!,
                    style: TextStyles.title.copyWith(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800),
                  ),
                )
            ],
          ),
        ),
      ],
    );
  }

  void _saveRewards() {
    sl<DiscountStorageController>()
        .saveReward(Constants.fortuneValues[giftIndex]);
    sl<DiscountStorageController>().saveSpinDate(DateTime.now());
    sl<DiscountStorageController>().savePoints(0 - 700);
  }

  Future _showDialog(BuildContext context, int index) {
    return showDialog(
        barrierColor: Colors.transparent,
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              alignment: Alignment.center,
              title: Text(
                'congratulation'.tr(),
                style: TextStyle(color: scheme.primary),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                            text: 'congratulation'.tr(),
                            style: TextStyle(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            )),
                        TextSpan(
                          text: _getMessageFromIndex(index),
                        ),
                      ],
                    ),
                  ),
                  Gap(20),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                        onPressed: () {
                          context.pop();
                          context.pop();
                        },
                        child: Text(
                          'exit'.tr(),
                          style: TextStyles.header.copyWith(
                              color: Colors.white, fontWeight: FontWeight.w600),
                        )),
                  )
                ],
              ),
            ),
          );
        });
  }

  String _getMessageFromIndex(int index) {
    if (index == 0) {
      return 'free_next_delivery'.tr();
    } else {
      return ' ,لقد حصلت على ${Constants.fortuneValues[index].title} على طلبك التالي ، نتمنى أن تستمتع بوجبتك مع جيبلي';
    }
  }
}
