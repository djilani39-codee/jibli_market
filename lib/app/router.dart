import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/presentation/main/views/main_view.dart';

import '../data/local_data_source/local_data_source.dart';
import '../data/local_data_source/locale_data_keys.dart';
import '../presentation/orders/history_orders_view.dart';
import 'application/product_order_bloc/product_order_bloc.dart';
import 'locator.dart';
import '../models/market.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../presentation/cart/cart_screen.dart';
import '../presentation/home/tabs/profile/edit_profile.dart';
import '../presentation/home/tabs/profile/profile_tab.dart';
import '../presentation/login/login_view.dart';
import '../presentation/login/otp_view.dart';
import '../presentation/login/signup_view.dart';
import '../presentation/market_/views/markets_view.dart';
import '../presentation/market_details/views/market_details_view.dart';
import '../presentation/offers/offer_screen.dart';
import '../presentation/onboarding/onboarding_screen.dart';
import '../presentation/splash/splash_screen.dart';
import '../presentation/wheel_of_luck/wheel_screen.dart';
import '../utils/ui/error_screen.dart';
import '../utils/ui/responsive_page.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  debugLogDiagnostics: true,
  errorBuilder: (context, state) => const ErrorScreen(),
  initialLocation: Routes.onboarding.path,
  routes: routes,
  redirect: (context, state) {
    final isLoggedIn = sl<AuthUtils>().isUserLoggedIn();

    final isShowSplash = sl<LocalDataSource>().getValue(
      LocaleDataKeys.isShowSplash,
      defaultValue: false,
    );

    final location = state.matchedLocation;

    final isOnLogin = location == Routes.login.path;
    final isOnOnboarding = location == Routes.onboarding.path;
    final isOnSignup =
        location == "${Routes.login.path}/${Routes.signUp.path}";

    // Logged in users
    if (isLoggedIn) {
      if (isOnLogin || isOnOnboarding) {
        return Routes.markets.path;
      }

      return null;
    }

    // First app open
    if (!isShowSplash && !isOnOnboarding) {
      return Routes.onboarding.path;
    }

    // Allow signup
    if (isOnSignup) {
      return null;
    }

    // Guest users
    if (!isOnLogin) {
      return Routes.login.path;
    }

    return null;
  },
//   redirect: (context, state) {
//     final isLoggedIn = sl<AuthUtils>().isUserLoggedIn();
//     final isShowSplash = sl<LocalDataSource>()
//         .getValue(LocaleDataKeys.isShowSplash, defaultValue: false);
//     ;
//     final isOnLogin = state.matchedLocation == Routes.login.path;
//
// // Not logged in → force login
//     if (!isShowSplash) {
//       return Routes.onboarding.path;
//     }
//     if (state.matchedLocation == "${Routes.login.path}/${Routes.signUp.path}") {
//       return null;
//     }
//
//     if (!isLoggedIn && !isOnLogin) {
//       return Routes.login.path;
//     }
//
// // Logged in → prevent going back to login
//     if (isLoggedIn && isOnLogin) {
//       return Routes.markets.path;
//     }
//
//     return null;
//   },
);

final routes = <RouteBase>[
  /// Splash
  GoRoute(
    path: Routes.splash.path,
    name: Routes.splash.name,
    // parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) => _buildPage(
      const SplashScreen(),
      state,
    ),
  ),

  /// Sign In
  GoRoute(
      path: Routes.login.path,
      name: Routes.login.name,
      // parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const LoginView(),
      routes: [
        GoRoute(
          path: Routes.signUp.path,
          name: Routes.signUp.name,
          parentNavigatorKey: rootNavigatorKey,
          pageBuilder: (context, state) => _buildPage(
            SignUpView(googleSignInAccount: state.extra as GoogleSignInAccount),
            state,
          ),
        ),
      ]),

  /// Sign Up

  /// Onboarding
  GoRoute(
    path: Routes.onboarding.path,
    name: Routes.onboarding.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) => _buildPage(
      const OnboardingScreen(),
      state,
    ),
  ),
  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        MainView(shell: navigationShell),
    branches: [
      StatefulShellBranch(
        initialLocation: Routes.historyOrder.path,
        routes: [
          GoRoute(
            path: Routes.historyOrder.path,
            name: Routes.historyOrder.name,
            builder: (context, state) => HistoryOrderViews(),
          ),
        ],
      ),
      StatefulShellBranch(
        initialLocation: Routes.markets.path,
        routes: [
          GoRoute(
            path: Routes.markets.path,
            name: Routes.markets.name,
            builder: (context, state) => MarketsViews(),
          ),
        ],
      ),
      StatefulShellBranch(
        initialLocation: Routes.profile.path,
        routes: [
          GoRoute(
            path: Routes.profile.path,
            name: Routes.profile.name,
            builder: (context, state) => ProfileView(),
          ),
        ],
      ),
    ],
  ),

  /// Home
  // GoRoute(
  //   path: Routes.home.path,
  //   name: Routes.home.name,
  //   parentNavigatorKey: rootNavigatorKey,
  //   pageBuilder: (context, state) => _buildPage(
  //     const HomeScreen(),
  //     state,
  //   ),
  // ),

  /// Wheel Screen
  GoRoute(
    path: Routes.wheel.path,
    name: Routes.wheel.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      return _buildPage(
        WheelScreen(),
        state,
      );
    },
  ),

  /// Cart
  GoRoute(
    path: Routes.cart.path,
    name: Routes.cart.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      final extra = state.extra;
      final args = extra is CartScreenArgs
          ? extra
          : CartScreenArgs(marketID: '');
      return _buildPage(
        CartScreen(args: args),
        state,
      );
    },
  ),

  /// Categories
  GoRoute(
    path: Routes.categories.path,
    name: Routes.categories.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      final market = state.extra as Market;
      return _buildPage(
        MarketDetailsView(market: market),
        state,
      );
    },
  ),

  /// Edit Profile
  GoRoute(
    path: Routes.editProfile.path,
    name: Routes.editProfile.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      return _buildPage(
        EditProfileView(),
        state,
      );
    },
  ),

  /// Product Screen
  // GoRoute(
  //   path: Routes.product.path,
  //   name: Routes.product.name,
  //   parentNavigatorKey: rootNavigatorKey,
  //   pageBuilder: (context, state) {
  //     final offer = state.extra as Offer;
  //     return _buildPage(
  //       ProductScreen(
  //         product: offer,
  //         serviceFee: null,
  //       ),
  //       state,
  //     );
  //   },
  // ),
  GoRoute(
    path: Routes.otp.path,
    name: Routes.otp.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      return _buildPage(
        OtpView(
          phoneNumber: state.uri.queryParameters['phone'] ?? "",
          name: state.uri.queryParameters['name'] ?? "",
          resource: state.extra as OtpResource,
        ),
        state,
      );
    },
  ),

  /// Offer Screen WITH BLoC
  GoRoute(
    path: Routes.offer.path,
    name: Routes.offer.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      final offer = state.extra as Offer;

      return _buildPage(
        BlocProvider(
          create: (context) => ProductOrderBloc(offer),
          child: OfferScreen(
            productOffer: offer,
            market: offer.market!,
          ),
        ),
        state,
      );
    },
  ),
];

/// ------------------------------
/// PAGE BUILDER WITH TRANSITION
/// ------------------------------
CustomTransitionPage _buildPage(Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    name: state.name,
    child: ResponsivePage(child: child),
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(1, 0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeIn)),
      ),
      child: child,
    ),
  );
}

enum Routes {
  splash("Splash", "/"),
  login("Login", "/login"),
  signUp("SignUp", "signup"),
  onboarding("Onboarding", "/onboarding"),
  home("Home", "/home"),
  historyOrder("history_order", "/history_order"),
  markets("markets", "/markets"),
  profile("profile", "/profile"),
  cart("Cart", "/cart"),
  wheel("Wheel", "/wheel"),
  categories("Categories", "/categories"),
  editProfile("EditProfile", "/editProfile"),
  product("Product", "/product"),
  otp("OTP", "/otp"),
  offer("Offer", "/offer"),
  ;

  final String name;
  final String path;

  const Routes(this.name, this.path);
}
