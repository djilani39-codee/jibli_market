import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/application/product_order_bloc/product_order_bloc.dart';
import 'package:market/app/presentation/cart/cart_screen.dart';
import 'package:market/app/presentation/home/home_screen.dart';
import 'package:market/app/presentation/home/tabs/profile/edit_profile.dart';
import 'package:market/app/presentation/login/signin_screen.dart';
import 'package:market/app/presentation/login/signup_screen.dart';
import 'package:market/app/presentation/market/product/product_screen.dart';
import 'package:market/app/presentation/onboarding/onboarding_screen.dart';

import '../../app/infrastructure/models/market.dart';
import '../../app/infrastructure/models/product.dart';
import '../../app/infrastructure/models/user.dart';
import '../../app/presentation/home/tabs/markets/offers/offer_screen.dart';
import '../../app/presentation/market/category/categories_screen.dart';
import '../../app/presentation/splash/splash_screen.dart';
import '../../app/presentation/wheel_of_luck/wheel_screen.dart';
import '../../utils/ui/error_screen.dart';
import '../../utils/ui/responsive_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case SplashScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const ResponsivePage(child: SplashScreen()),
        );

      case SignInScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const ResponsivePage(child: SignInScreen()),
        );
      case WheelScreen.route:
        var user = routeSettings.arguments as User;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: WheelScreen(
            user: user,
          )),
        );
      case OnboardingScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const ResponsivePage(child: OnboardingScreen()),
        );
      case HomeScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const ResponsivePage(child: HomeScreen()),
        );
      case CartScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: CartScreen(
            serviceFee: routeSettings.arguments as double,
          )),
        );

      case CategoriesScreen.route:
        var market = routeSettings.arguments as Market;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: CategoriesScreen(
            market: market,
          )),
        );
      case EditProfile.route:
        var user = routeSettings.arguments as User;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: EditProfile(
            user: user,
          )),
        );

      case ProductScreen.route:
        var product = routeSettings.arguments as Offer;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: ProductScreen(
            product: product,
            serviceFee: null,
          )),
        );

      case OfferScreen.route:
        var product = routeSettings.arguments as Offer;

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ResponsivePage(
              child: BlocProvider(
            create: (context) => ProductOrderBloc(product),
            child: OfferScreen(
              product: product,
              market: product.market!,
            ),
          )),
        );

      case SignUpScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => const ResponsivePage(child: SignUpScreen()),
        );
      case OTPScreen.route:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) {
            final args = routeSettings.arguments as Map<String, dynamic>;
            return ResponsivePage(
                child: OTPScreen(
              phoneNumber: args["phone"]?.toString() ?? '',
              editPhoneNuber: args["edit"] == "1",
              name: args["full_name"] as String?,
            ));
          },
        );
      default:
        return errorRoute(routeSettings);
    }
  }

  static Route<dynamic> errorRoute(RouteSettings routeSettings) {
    return MaterialPageRoute(
      settings: routeSettings,
      builder: (_) => const ErrorScreen(),
    );
  }
}

class ResponsivePageRoute extends PageRouteBuilder {
  ResponsivePageRoute({
    required RouteSettings settings,
    required WidgetBuilder builder,
    Color barrierColor = const Color(0x80000000),
    Duration transitionDuration = const Duration(milliseconds: 200),
    Curve transitionCurve = Curves.easeInOut,
  }) : super(
          settings: settings,
          pageBuilder: (context, animation, _) => FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: transitionCurve,
            ),
            child: ResponsivePage(child: builder(context)),
          ),
          transitionDuration: transitionDuration,
          reverseTransitionDuration: transitionDuration,
          opaque: false,
          barrierDismissible: true,
          barrierColor: barrierColor,
          fullscreenDialog: true,
        );
}
