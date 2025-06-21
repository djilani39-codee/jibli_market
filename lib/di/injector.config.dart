// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:market/app/application/auth_bloc/auth_bloc.dart' as _i331;
import 'package:market/app/application/category_bloc/category_bloc.dart'
    as _i523;
import 'package:market/app/application/discount_bloc/discount_bloc.dart'
    as _i810;
import 'package:market/app/application/location_bloc/location_bloc.dart'
    as _i534;
import 'package:market/app/application/market_bloc/market_bloc.dart' as _i843;
import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart'
    as _i184;
import 'package:market/app/application/offer_bloc/offer_bloc.dart' as _i345;
import 'package:market/app/application/order_bloc/order_bloc.dart' as _i472;
import 'package:market/app/application/product_bloc/product_bloc.dart' as _i590;
import 'package:market/app/application/settings_bloc/settings_bloc.dart'
    as _i554;
import 'package:market/app/infrastructure/data_sources/local_data_source/auth_local_datasource.dart'
    as _i968;
import 'package:market/app/infrastructure/data_sources/local_data_source/discount_local_datasource.dart'
    as _i217;
import 'package:market/app/infrastructure/data_sources/remote_data_source/address_remote_datasource.dart'
    as _i592;
import 'package:market/app/infrastructure/data_sources/remote_data_source/auth_remote_datasource.dart'
    as _i842;
import 'package:market/app/infrastructure/data_sources/remote_data_source/category_remote_datasource.dart'
    as _i202;
import 'package:market/app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart'
    as _i399;
import 'package:market/app/infrastructure/data_sources/remote_data_source/market_remote_datasource.dart'
    as _i608;
import 'package:market/app/infrastructure/data_sources/remote_data_source/marketCategory_remote_datasource.dart'
    as _i757;
import 'package:market/app/infrastructure/data_sources/remote_data_source/order_remote_datasource.dart'
    as _i466;
import 'package:market/app/infrastructure/data_sources/remote_data_source/product_remote_datasource.dart'
    as _i155;
import 'package:market/app/infrastructure/data_sources/remote_data_source/settings_remote_datasource.dart'
    as _i108;
import 'package:market/app/infrastructure/repositories/auth_repository.dart'
    as _i558;
import 'package:market/app/infrastructure/repositories/category_repository.dart'
    as _i304;
import 'package:market/app/infrastructure/repositories/discount_repository.dart'
    as _i767;
import 'package:market/app/infrastructure/repositories/market_repository.dart'
    as _i303;
import 'package:market/app/infrastructure/repositories/marketCategory_repository.dart'
    as _i900;
import 'package:market/app/infrastructure/repositories/order_repository.dart'
    as _i710;
import 'package:market/app/infrastructure/repositories/product_repository.dart'
    as _i68;
import 'package:market/app/infrastructure/repositories/settings_repository.dart'
    as _i158;
import 'package:market/di/module.dart' as _i336;
import 'package:sign_in_with_apple/sign_in_with_apple.dart' as _i264;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => registerModule.flutterSecureStorage);
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i116.GoogleSignIn>(() => registerModule.googleSignIn);
    gh.lazySingleton<_i264.SignInWithApple>(
        () => registerModule.signInWithApple);
    gh.lazySingleton<_i973.InternetConnectionChecker>(
        () => registerModule.internetConnectionChecker);
    gh.lazySingleton<_i608.MarketRemoteDataSource>(
        () => _i608.MarketRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i399.DeliveryCostRemoteDataSource>(
        () => _i399.DeliveryCostRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i155.ProductRemoteDataSource>(
        () => _i155.ProductRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i466.OrderRemoteDataSource>(
        () => _i466.OrderRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i202.CategoryRemoteDataSource>(
        () => _i202.CategoryRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i108.SettingsRemoteDataSource>(
        () => _i108.SettingsRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i842.AuthRemoteDataSource>(
        () => _i842.AuthRemoteDataSource(gh<_i519.Client>()));
    gh.lazySingleton<_i217.DiscountLocalDataSource>(
        () => _i217.DiscountLocalDataSource(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i968.AuthLocalDataSource>(
        () => _i968.AuthLocalDataSource(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i158.SettingsRepository>(
        () => _i158.SettingsRepository(gh<_i108.SettingsRemoteDataSource>()));
    gh.lazySingleton<_i558.AuthRepository>(() => _i558.AuthRepository(
          gh<_i968.AuthLocalDataSource>(),
          gh<_i842.AuthRemoteDataSource>(),
          gh<_i973.InternetConnectionChecker>(),
          gh<_i116.GoogleSignIn>(),
        ));
    gh.lazySingleton<_i767.DiscountRepository>(
        () => _i767.DiscountRepository(gh<_i217.DiscountLocalDataSource>()));
    gh.factory<_i534.LocationBloc>(
        () => _i534.LocationBloc(gh<_i399.DeliveryCostRemoteDataSource>()));
    gh.lazySingleton<_i304.CategoryRepository>(() => _i304.CategoryRepository(
          gh<_i202.CategoryRemoteDataSource>(),
          gh<_i155.ProductRemoteDataSource>(),
        ));
    gh.lazySingleton<_i592.AddressRemoteDataSource>(
        () => _i592.AddressRemoteDataSource(gh<_i519.Client>()));
    gh.factory<_i331.OTPBloc>(() => _i331.OTPBloc(gh<_i558.AuthRepository>()));
    gh.lazySingleton<_i757.MarketCategoryRemoteDataSource>(
        () => _i757.MarketCategoryRemoteDataSource(
              gh<_i519.Client>(),
              gh<_i558.FlutterSecureStorage>(),
            ));
    gh.lazySingleton<_i303.MarketRepository>(() => _i303.MarketRepository(
          gh<_i608.MarketRemoteDataSource>(),
          gh<_i973.InternetConnectionChecker>(),
        ));
    gh.factory<_i843.MarketBloc>(
        () => _i843.MarketBloc(gh<_i303.MarketRepository>()));
    gh.factory<_i554.SettingsBloc>(
        () => _i554.SettingsBloc(gh<_i158.SettingsRepository>()));
    gh.factory<_i810.DiscountBloc>(
        () => _i810.DiscountBloc(gh<_i767.DiscountRepository>()));
    gh.lazySingleton<_i68.ProductRepository>(
        () => _i68.ProductRepository(gh<_i155.ProductRemoteDataSource>()));
    gh.lazySingleton<_i710.OrderRepository>(() => _i710.OrderRepository(
          gh<_i968.AuthLocalDataSource>(),
          gh<_i466.OrderRemoteDataSource>(),
        ));
    gh.factory<_i523.CategoryBloc>(
        () => _i523.CategoryBloc(gh<_i304.CategoryRepository>()));
    gh.factory<_i590.ProductBloc>(
        () => _i590.ProductBloc(gh<_i68.ProductRepository>()));
    gh.factory<_i345.OfferBloc>(
        () => _i345.OfferBloc(gh<_i68.ProductRepository>()));
    gh.singleton<_i900.SettingsRepository>(() => _i900.SettingsRepository(
          gh<_i757.MarketCategoryRemoteDataSource>(),
          gh<_i558.FlutterSecureStorage>(),
        ));
    gh.factory<_i331.AuthBloc>(() => _i331.AuthBloc(
          gh<_i116.GoogleSignIn>(),
          gh<_i558.AuthRepository>(),
        ));
    gh.factory<_i472.OrderBloc>(
        () => _i472.OrderBloc(gh<_i710.OrderRepository>()));
    gh.lazySingleton<_i900.MarketCategoryRepository>(() =>
        _i900.MarketCategoryRepository(
            gh<_i757.MarketCategoryRemoteDataSource>()));
    gh.factory<_i184.MarketCategoryBloc>(
        () => _i184.MarketCategoryBloc(gh<_i900.MarketCategoryRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i336.RegisterModule {}
