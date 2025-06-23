import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:market/app/presentation/login/signup_screen.dart';
import 'package:market/app/presentation/wheel_of_luck/wheel_screen.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/config/theme/text_styles.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../di/injector.dart';
import '../../../utils/ui/animated_sticky_header/custom_shape.dart';
import '../../application/auth_bloc/auth_bloc.dart';
import '../home/home_screen.dart';

class SignInScreen extends StatefulWidget {
  static const route = '/SignInScreen';

  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  AuthBloc get authBloc => context.read<AuthBloc>();

  void _navigateToSignUpScreen(GoogleSignInAccount? googleSignInAccount) {
    if (googleSignInAccount != null) {
      Navigator.pushNamed(context, SignUpScreen.route);
    }
  }

  Future<void> _onSignUpPressed() async {
    if (Platform.isAndroid) {
      await getIt<GoogleSignIn>().signOut();
      GoogleSignInAccount? googleSignInAccount =
          await getIt<GoogleSignIn>().signIn();
      _navigateToSignUpScreen(googleSignInAccount);
    }
    if (Platform.isIOS) {
      await getIt<GoogleSignIn>().signOut();
      GoogleSignInAccount? googleSignInAccount =
          await getIt<GoogleSignIn>().signIn();
      _navigateToSignUpScreen(googleSignInAccount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scheme.onPrimary,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            if (state.user.address != null &&
                int.parse(state.user.address!) >= 700) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  WheelScreen.route, (route) => false,
                  arguments: state.user);
            } else {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil(HomeScreen.route, (route) => false);
            }
          }
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(
              state.error,
              style: TextStyles.header,
            )));
          }
        },
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipPath(
                  clipper: CustomShape(),
                  child: Image.asset(
                    'assets/img/bg_image.jpg',
                    height: context.height / 2,
                    fit: BoxFit.cover,
                    width: context.width,
                  ),
                ),
                Row(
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
                BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
                  if (state is Loading) {
                    return const CircularProgressIndicator();
                  } else {
                    if (Platform.isAndroid) {
                      return Column(
                        children: [
                          SignInWithAppleButton(
                            onPressed: () async {
                              final credential =
                                  await SignInWithApple.getAppleIDCredential(
                                scopes: [
                                  AppleIDAuthorizationScopes.email,
                                  AppleIDAuthorizationScopes.fullName,
                                ],
                              );
                              print(credential.userIdentifier);
                              // Now send the credential (especially `credential.authorizationCode`) to your server to create a session
                              // after they have been validated with Apple (see `Integration` section for more information on how to do this)
                            },
                          ),
                          MButton(
                            onTap: () => authBloc.add(SignInRequested()),
                            text: 'sign_in_with_google'.tr(),
                          ),
                          const SizedBox(height: 10),
                          MButton(
                            onTap: () async => await _onSignUpPressed(),
                            text: 'sign_up'.tr(),
                            bordered: true,
                          ),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        MButton(
                          leading: const SizedBox(
                            height: 20,
                            width: 20,
                            child: CustomPaint(
                              painter: AppleLogoPainter(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          onTap: () => authBloc.add(SignInSignUpAppleRequested()),
                          text: 'sign_in_with_apple'.tr(),
                        ),
                      ],
                    );
                  }
                }),
                Text(
                  'Jibli ${DateTime.now().year}°',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
