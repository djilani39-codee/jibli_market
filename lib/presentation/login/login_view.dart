import 'dart:io';

import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:market/app/router.dart';
import 'package:market/app/theme.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/core/loast.dart';
import 'package:market/presentation/login/view_model/login_view_model.dart';
import 'package:market/presentation/login/view_model/sign_up_view_model.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../app/locator.dart';
import '../../../utils/ui/animated_sticky_header/custom_shape.dart';
import '../../app/theme/text_styles.dart';
import '../../data/services/auth/request/auth_request.dart';
import '../home/views/home_screen.dart';
import '../widgets/loading_widget.dart';

class LoginView extends StatefulWidget {
  static const route = '/SignInScreen';

  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // AuthBloc get authBloc => context.read<AuthBloc>();

  // void _navigateToSignUpScreen(GoogleSignInAccount? googleSignInAccount) {
  //   if (googleSignInAccount != null) {
  //     Navigator.pushNamed(context, SignUpScreen.route);
  //   }
  // }

  // Future<void> _onSignUpPressed() async {
  //   if (Platform.isAndroid) {
  //     await sl<GoogleSignIn>().signOut();
  //     GoogleSignInAccount? googleSignInAccount =
  //         await sl<GoogleSignIn>().signIn();
  //     _navigateToSignUpScreen(googleSignInAccount);
  //   }
  //   if (Platform.isIOS) {
  //     await sl<GoogleSignIn>().signOut();
  //     GoogleSignInAccount? googleSignInAccount =
  //         await sl<GoogleSignIn>().signIn();
  //     _navigateToSignUpScreen(googleSignInAccount);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LoginViewModel(),
        ),
        BlocProvider(
          create: (context) => SignUpViewModel(),
        ),
      ],
      child: BlocListener<LoginViewModel, BaseState>(
        listener: (context, state) {
          if (state.isSuccess) {
            context.goNamed(Routes.markets.name);
          }
        },
        child: Scaffold(
            // backgroundColor: scheme.onPrimary,
            body: Center(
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
              SizedBox(
                width: double.infinity,
                child: BlocBuilder<LoginViewModel, BaseState>(
                    builder: (context, state) {
                  if (Platform.isAndroid) {
                    return Padding(
                      padding: kPadding.copyWith(top: 0, bottom: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          BlocBuilder<LoginViewModel, BaseState>(
                            builder: (context, state) {
                              return TextButton(
                                onPressed: () async {
                                  if (context
                                      .read<LoginViewModel>()
                                      .state
                                      .isLoading) {
                                    return;
                                  }
                                  try {
                                    final googleUser = await GoogleSignIn
                                        .instance
                                        .authenticate();

                                    if (!mounted) return;

                                    context.read<LoginViewModel>().login(
                                          request: LoginRequest(
                                            email: googleUser.email,
                                            password: googleUser.id,
                                          ),
                                        );
                                  } on GoogleSignInException catch (e) {
                                    if (e.code ==
                                        GoogleSignInExceptionCode.canceled) {
                                      // User canceled sign-in → do nothing
                                      return;
                                    }

                                    showErrorToast("something_went_wrong".tr());
                                  } catch (e) {
                                    showErrorToast("something_went_wrong".tr());
                                  } finally {
                                    await GoogleSignIn.instance.signOut();
                                  }
                                },
                                child: state.maybeWhen(
                                  loading: () => const LoadingWidget(),
                                  orElse: () => Text("sign_in_with_google".tr(),
                                      style: TextStyles.body.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      )),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 10),
                          BlocBuilder<SignUpViewModel, BaseState>(
                            builder: (context, state) {
                              return ElevatedButton(
                                onPressed: () async {
                                  if (context
                                      .read<LoginViewModel>()
                                      .state
                                      .isLoading) {
                                    return;
                                  }
                                  try {
                                    final googleUser = await GoogleSignIn
                                        .instance
                                        .authenticate();
                                    if (!mounted) return;
                                    context.pushNamed(
                                      Routes.signUp.name,
                                      extra: googleUser,
                                    );
                                  } on GoogleSignInException catch (e) {
                                    if (e.code ==
                                        GoogleSignInExceptionCode.canceled) {
                                      // User canceled sign-in → do nothing
                                      return;
                                    }

                                    // Handle other Google sign-in errors here
                                    debugPrint('Google sign-in error: $e');
                                  } catch (e) {
                                    debugPrint('Unexpected error: $e');
                                  } finally {
                                    await GoogleSignIn.instance.signOut();
                                  }

                                  // await GoogleSignIn.instance
                                  //     .authenticate()
                                  //     .then((googleUser) {
                                  //   if (!mounted) return;
                                  //   context.read<LoginViewModel>().login(
                                  //         request: LoginRequest(
                                  //           email: googleUser.email,
                                  //           password: googleUser.id,
                                  //         ),
                                  //       );
                                  // }).catchError((error) async {
                                  //   if (error is GoogleSignInException &&
                                  //       error.code ==
                                  //           GoogleSignInExceptionCode.canceled) {}
                                  //
                                  //   await GoogleSignIn.instance.signOut();
                                  // });
                                },
                                child: state.maybeWhen(
                                  loading: () => const LoadingWidget(),
                                  orElse: () => Text("sign_up".tr(),
                                      style: TextStyles.body.copyWith(
                                        // color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      )),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }

                  return Padding(
                    padding: kPadding.copyWith(top: 0, bottom: 0),
                    child: Column(
                      children: [
                        BlocBuilder<LoginViewModel, BaseState>(
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              child: TextButton(
                                onPressed: () {
                                  if (kDebugMode) {
                                    context
                                        .read<LoginViewModel>()
                                        .loginWithApple(
                                            request: LoginRequest(
                                          id: "000247.e9c6cc098fa44ef69802b752de13b6fe.0027",
                                          name: "",
                                        ));
                                  }
                                  // FirebaseMessaging.instance
                                  //     .getToken()
                                  //     .then((token) {
                                  //   // context.read<LoginCubit>().socialLogin(
                                  //   //   loginRequest: SocialLoginRequest(
                                  //   //     socialProvider: "apple",
                                  //   //     token: value.identityToken,
                                  //   //     fcmToken: token,
                                  //   //     firstName: value.givenName ?? "",
                                  //   //     lastName: value.familyName ?? "",
                                  //   //   ),
                                  //   // );
                                  // }
                                  // );
                                  if (context
                                      .read<LoginViewModel>()
                                      .state
                                      .isLoading) {
                                    return;
                                  }
                                  SignInWithApple.getAppleIDCredential(
                                    scopes: [
                                      AppleIDAuthorizationScopes.email,
                                      AppleIDAuthorizationScopes.fullName,
                                    ],
                                  ).then(
                                    (value) {
                                      if (!mounted) return;
                                      context
                                          .read<LoginViewModel>()
                                          .loginWithApple(
                                              request: LoginRequest(
                                            id: value.userIdentifier,
                                            name:
                                                "${value.givenName} ${value.familyName}",
                                          )
                                              // FirebaseMessaging.instance
                                              //     .getToken()
                                              //     .then((token) {
                                              //   // context.read<LoginCubit>().socialLogin(
                                              //   //   loginRequest: SocialLoginRequest(
                                              //   //     socialProvider: "apple",
                                              //   //     token: value.identityToken,
                                              //   //     fcmToken: token,
                                              //   //     firstName: value.givenName ?? "",
                                              //   //     lastName: value.familyName ?? "",
                                              //   //   ),
                                              //   // );
                                              // }
                                              )
                                          .catchError((error) {});
                                    },
                                  );
                                },
                                child: state.maybeWhen(
                                  loading: () => const LoadingWidget(),
                                  orElse: () => Row(
                                    spacing: 10,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CustomPaint(
                                          painter: AppleLogoPainter(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      Text('sign_in_with_apple'.tr(),
                                          style: TextStyles.body.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ),
              SafeArea(
                top: false,
                child: Text(
                  'Jibli ${DateTime.now().year}°',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
