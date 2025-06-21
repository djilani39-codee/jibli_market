import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/app/application/discount_bloc/discount_bloc.dart';
import 'package:market/app/application/location_bloc/location_bloc.dart';
import 'package:market/app/application/market_bloc/market_bloc.dart';
import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/application/order_bloc/order_bloc.dart';
import 'package:market/app/application/product_bloc/product_bloc.dart';
import 'package:market/app/application/settings_bloc/settings_bloc.dart';
import 'package:market/app/presentation/home/home_screen.dart';
import 'package:market/di/injector.dart';

import '../../../config/routes/app_router.dart';
import '../../../config/theme/theme_cubit.dart';
import '../../application/auth_bloc/auth_bloc.dart';
import '../../application/category_bloc/category_bloc.dart';
import '../splash/splash_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppProvider extends StatelessWidget {
  const AppProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      useOnlyLangCode: true,
      saveLocale: true,
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
        Locale('fr'),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ThemeCubit()),
          BlocProvider(create: (context) => getIt<LocationBloc>()),
          BlocProvider(create: (context) => getIt<MarketCategoryBloc>()),
          BlocProvider(create: (context) => CartBloc()),
          BlocProvider(create: (context) => getIt<AuthBloc>()),
          BlocProvider(create: (context) => getIt<OTPBloc>()),
          BlocProvider(create: (context) => getIt<DiscountBloc>()),
          BlocProvider(create: (context) => getIt<MarketBloc>()),
          BlocProvider(create: (context) => getIt<CategoryBloc>()),
          BlocProvider(create: (context) => getIt<ProductBloc>()),
          BlocProvider(create: (context) => getIt<OrderBloc>()),
          BlocProvider(create: (context) => getIt<OfferBloc>()),
          BlocProvider(create: (context) => getIt<SettingsBloc>()),
        ],
        child: const MarketApp(),
      ),
    );
  }
}

class MarketApp extends StatelessWidget {
  const MarketApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      color: Theme.of(context).primaryColor,
      darkTheme: context.watch<ThemeCubit>().darkTheme,
      themeMode: context.watch<ThemeCubit>().themeMode,
      theme: context.watch<ThemeCubit>().lightTheme,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: SplashScreen.route,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
