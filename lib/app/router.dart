import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:market/app/application/product_order_bloc/product_order_bloc.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/presentation/main/views/main_view.dart';

import '../models/market.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../presentation/cart/cart_screen.dart';
import '../presentation/home/tabs/profile/profile_tab.dart';
import '../presentation/home/views/home_screen.dart';
import '../presentation/home/tabs/profile/edit_profile.dart';
import '../presentation/login/otp_view.dart';
import '../presentation/login/login_view.dart';
import '../presentation/login/signup_view.dart';
import '../presentation/market_/views/markets_view.dart';
import '../presentation/market_details/product/product_screen.dart';
import '../presentation/market_details/views/market_details_view.dart';
import '../presentation/offers/offer_screen.dart';
import '../presentation/onboarding/onboarding_screen.dart';
import '../presentation/orders/orders_tab.dart';
import '../presentation/splash/splash_screen.dart';
import '../presentation/wheel_of_luck/wheel_screen.dart';
import '../utils/ui/error_screen.dart';
import '../utils/ui/responsive_page.dart';

// class AppRouter {
//   static Route<dynamic> generateRoute(RouteSettings routeSettings) {
//     switch (routeSettings.name) {
//       case SplashScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => const ResponsivePage(child: SplashScreen()),
//         );
//
//       case SignInScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => const ResponsivePage(child: SignInScreen()),
//         );
//       case WheelScreen.route:
//         var user = routeSettings.arguments as User;
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: WheelScreen(
//             user: user,
//           )),
//         );
//       case OnboardingScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => const ResponsivePage(child: OnboardingScreen()),
//         );
//       case HomeScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => const ResponsivePage(child: HomeScreen()),
//         );
//       case CartScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: CartScreen(
//             serviceFee: routeSettings.arguments as double,
//           )),
//         );
//
//       case CategoriesScreen.route:
//         var market = routeSettings.arguments as Market;
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: CategoriesScreen(
//             market: market,
//           )),
//         );
//       case EditProfile.route:
//         var user = routeSettings.arguments as User;
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: EditProfile(
//             user: user,
//           )),
//         );
//
//       case ProductScreen.route:
//         var product = routeSettings.arguments as Offer;
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: ProductScreen(
//             product: product,
//             serviceFee: null,
//           )),
//         );
//
//       case OfferScreen.route:
//         var product = routeSettings.arguments as Offer;
//
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => ResponsivePage(
//               child: BlocProvider(
//             create: (context) => ProductOrderBloc(product),
//             child: OfferScreen(
//               product: product,
//               market: product.market!,
//             ),
//           )),
//         );
//
//       case SignUpScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) => const ResponsivePage(child: SignUpScreen()),
//         );
//       case OTPScreen.route:
//         return MaterialPageRoute(
//           settings: routeSettings,
//           builder: (_) {
//             final args = routeSettings.arguments as Map<String, dynamic>;
//             return ResponsivePage(
//                 child: OTPScreen(
//               phoneNumber: args["phone"]?.toString() ?? '',
//               editPhoneNuber: args["edit"] == "1",
//               name: args["full_name"] as String?,
//             ));
//           },
//         );
//       default:
//         return errorRoute(routeSettings);
//     }
//   }
//
//   static Route<dynamic> errorRoute(RouteSettings routeSettings) {
//     return MaterialPageRoute(
//       settings: routeSettings,
//       builder: (_) => const ErrorScreen(),
//     );
//   }
// }
//
// class ResponsivePageRoute extends PageRouteBuilder {
//   ResponsivePageRoute({
//     required RouteSettings settings,
//     required WidgetBuilder builder,
//     Color barrierColor = const Color(0x80000000),
//     Duration transitionDuration = const Duration(milliseconds: 200),
//     Curve transitionCurve = Curves.easeInOut,
//   }) : super(
//           settings: settings,
//           pageBuilder: (context, animation, _) => FadeTransition(
//             opacity: CurvedAnimation(
//               parent: animation,
//               curve: transitionCurve,
//             ),
//             child: ResponsivePage(child: builder(context)),
//           ),
//           transitionDuration: transitionDuration,
//           reverseTransitionDuration: transitionDuration,
//           opaque: false,
//           barrierDismissible: true,
//           barrierColor: barrierColor,
//           fullscreenDialog: true,
//         );
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// Screens
import 'package:market/utils/ui/error_screen.dart';
import 'package:market/utils/ui/responsive_page.dart';
import 'application/product_order_bloc/product_order_bloc.dart';
import 'locator.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  debugLogDiagnostics: true,
  errorBuilder: (context, state) => const ErrorScreen(),
  initialLocation: Routes.login.path,
  routes: routes,
  redirect: (context, state) {
    final isLoggedIn = sl<AuthUtils>().isUserLoggedIn();
    final isOnLogin = state.matchedLocation == Routes.login.path;

// Not logged in → force login
    if (!isLoggedIn && !isOnLogin) {
      return Routes.login.path;
    }

// Logged in → prevent going back to login
    if (isLoggedIn && isOnLogin) {
      return Routes.markets.path;
    }

    return null;
  },
);

final routes = <RouteBase>[
  /// Splash
  GoRoute(
    path: Routes.splash.path,
    name: Routes.splash.name,
    parentNavigatorKey: rootNavigatorKey,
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
  ),

  /// Sign Up
  GoRoute(
    path: Routes.signUp.path,
    name: Routes.signUp.name,
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) => _buildPage(
      SignUpView(googleSignInAccount: state.extra as GoogleSignInAccount),
      state,
    ),
  ),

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
      // StatefulShellBranch(
      //   initialLocation: Routes.home.path,
      //   routes: [
      //     GoRoute(
      //       path: Routes.home.path,
      //       name: Routes.home.name,
      //       builder: (context, state) => HomeScreen(),
      //     ),
      //   ],
      // ),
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
      final user = state.extra as User;
      return _buildPage(
        WheelScreen(user: user),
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
      final serviceFee = state.extra as double;
      return _buildPage(
        CartScreen(serviceFee: serviceFee),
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
      final user = state.extra as User;
      return _buildPage(
        EditProfile(user: user),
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
          isEditing: (state.extra as bool?) ?? false,
          phoneNumber: state.uri.queryParameters['phone'] ?? "",
          name: state.uri.queryParameters['full_name'] ?? "",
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
            product: offer,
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
  signUp("SignUp", "/signup"),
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
