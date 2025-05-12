// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i5;
import 'package:get_it/get_it.dart' as _i1;
import 'package:google_sign_in/google_sign_in.dart' as _i6;
import 'package:http/http.dart' as _i3;
import 'package:injectable/injectable.dart' as _i2;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i7;
import 'package:market/app/application/auth_bloc/auth_bloc.dart' as _i28;
import 'package:market/app/application/category_bloc/category_bloc.dart'
    as _i33;
import 'package:market/app/application/discount_bloc/discount_bloc.dart'
    as _i34;
import 'package:market/app/application/location_bloc/location_bloc.dart' as _i8;
import 'package:market/app/application/market_bloc/market_bloc.dart' as _i26;
import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart'
    as _i27;
import 'package:market/app/application/offer_bloc/offer_bloc.dart' as _i29;
import 'package:market/app/application/order_bloc/order_bloc.dart' as _i35;
import 'package:market/app/application/product_bloc/product_bloc.dart' as _i31;
import 'package:market/app/application/settings_bloc/settings_bloc.dart'
    as _i32;
import 'package:market/app/infrastructure/data_sources/local_data_source/auth_local_datasource.dart'
    as _i19;
import 'package:market/app/infrastructure/data_sources/local_data_source/discount_local_datasource.dart'
    as _i24;
import 'package:market/app/infrastructure/data_sources/remote_data_source/address_remote_datasource.dart'
    as _i18;
import 'package:market/app/infrastructure/data_sources/remote_data_source/auth_remote_datasource.dart'
    as _i20;
import 'package:market/app/infrastructure/data_sources/remote_data_source/category_remote_datasource.dart'
    as _i22;
import 'package:market/app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart'
    as _i4;
import 'package:market/app/infrastructure/data_sources/remote_data_source/market_remote_datasource.dart'
    as _i11;
import 'package:market/app/infrastructure/data_sources/remote_data_source/marketCategory_remote_datasource.dart'
    as _i9;
import 'package:market/app/infrastructure/data_sources/remote_data_source/order_remote_datasource.dart'
    as _i13;
import 'package:market/app/infrastructure/data_sources/remote_data_source/product_remote_datasource.dart'
    as _i14;
import 'package:market/app/infrastructure/data_sources/remote_data_source/settings_remote_datasource.dart'
    as _i16;
import 'package:market/app/infrastructure/repositories/auth_repository.dart'
    as _i21;
import 'package:market/app/infrastructure/repositories/category_repository.dart'
    as _i23;
import 'package:market/app/infrastructure/repositories/discount_repository.dart'
    as _i25;
import 'package:market/app/infrastructure/repositories/market_repository.dart'
    as _i12;
import 'package:market/app/infrastructure/repositories/marketCategory_repository.dart'
    as _i10;
import 'package:market/app/infrastructure/repositories/order_repository.dart'
    as _i30;
import 'package:market/app/infrastructure/repositories/product_repository.dart'
    as _i15;
import 'package:market/app/infrastructure/repositories/settings_repository.dart'
    as _i17;
import 'package:market/di/module.dart' as _i36;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i3.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i4.DeliveryCostRemoteDataSource>(
        () => _i4.DeliveryCostRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i5.FlutterSecureStorage>(
        () => registerModule.flutterSecureStorage);
    gh.lazySingleton<_i6.GoogleSignIn>(() => registerModule.googleSignIn);
    gh.lazySingleton<_i7.InternetConnectionChecker>(
        () => registerModule.internetConnectionChecker);
    gh.factory<_i8.LocationBloc>(
        () => _i8.LocationBloc(gh<_i4.DeliveryCostRemoteDataSource>()));
    gh.lazySingleton<_i9.MarketCategoryRemoteDataSource>(
        () => _i9.MarketCategoryRemoteDataSource(
              gh<_i3.Client>(),
              gh<_i5.FlutterSecureStorage>(),
            ));
    gh.lazySingleton<_i10.MarketCategoryRepository>(() =>
        _i10.MarketCategoryRepository(
            gh<_i9.MarketCategoryRemoteDataSource>()));
    gh.lazySingleton<_i11.MarketRemoteDataSource>(
        () => _i11.MarketRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i12.MarketRepository>(() => _i12.MarketRepository(
          gh<_i11.MarketRemoteDataSource>(),
          gh<_i7.InternetConnectionChecker>(),
        ));
    gh.lazySingleton<_i13.OrderRemoteDataSource>(
        () => _i13.OrderRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i14.ProductRemoteDataSource>(
        () => _i14.ProductRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i15.ProductRepository>(
        () => _i15.ProductRepository(gh<_i14.ProductRemoteDataSource>()));
    gh.lazySingleton<_i16.SettingsRemoteDataSource>(
        () => _i16.SettingsRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i17.SettingsRepository>(
        () => _i17.SettingsRepository(gh<_i16.SettingsRemoteDataSource>()));
    gh.singleton<_i10.SettingsRepository>(() => _i10.SettingsRepository(
          gh<_i9.MarketCategoryRemoteDataSource>(),
          gh<_i5.FlutterSecureStorage>(),
        ));
    gh.lazySingleton<_i18.AddressRemoteDataSource>(
        () => _i18.AddressRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i19.AuthLocalDataSource>(
        () => _i19.AuthLocalDataSource(gh<_i5.FlutterSecureStorage>()));
    gh.lazySingleton<_i20.AuthRemoteDataSource>(
        () => _i20.AuthRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i21.AuthRepository>(() => _i21.AuthRepository(
          gh<_i19.AuthLocalDataSource>(),
          gh<_i20.AuthRemoteDataSource>(),
          gh<_i7.InternetConnectionChecker>(),
          gh<_i6.GoogleSignIn>(),
        ));
    gh.lazySingleton<_i22.CategoryRemoteDataSource>(
        () => _i22.CategoryRemoteDataSource(gh<_i3.Client>()));
    gh.lazySingleton<_i23.CategoryRepository>(() => _i23.CategoryRepository(
          gh<_i22.CategoryRemoteDataSource>(),
          gh<_i14.ProductRemoteDataSource>(),
        ));
    gh.lazySingleton<_i24.DiscountLocalDataSource>(
        () => _i24.DiscountLocalDataSource(gh<_i5.FlutterSecureStorage>()));
    gh.lazySingleton<_i25.DiscountRepository>(
        () => _i25.DiscountRepository(gh<_i24.DiscountLocalDataSource>()));
    gh.factory<_i26.MarketBloc>(
        () => _i26.MarketBloc(gh<_i12.MarketRepository>()));
    gh.factory<_i27.MarketCategoryBloc>(
        () => _i27.MarketCategoryBloc(gh<_i10.MarketCategoryRepository>()));
    gh.factory<_i28.OTPBloc>(() => _i28.OTPBloc(gh<_i21.AuthRepository>()));
    gh.factory<_i29.OfferBloc>(
        () => _i29.OfferBloc(gh<_i15.ProductRepository>()));
    gh.lazySingleton<_i30.OrderRepository>(() => _i30.OrderRepository(
          gh<_i19.AuthLocalDataSource>(),
          gh<_i13.OrderRemoteDataSource>(),
        ));
    gh.factory<_i31.ProductBloc>(
        () => _i31.ProductBloc(gh<_i15.ProductRepository>()));
    gh.factory<_i32.SettingsBloc>(
        () => _i32.SettingsBloc(gh<_i17.SettingsRepository>()));
    gh.factory<_i28.AuthBloc>(() => _i28.AuthBloc(
          gh<_i6.GoogleSignIn>(),
          gh<_i21.AuthRepository>(),
        ));
    gh.factory<_i33.CategoryBloc>(
        () => _i33.CategoryBloc(gh<_i23.CategoryRepository>()));
    gh.factory<_i34.DiscountBloc>(
        () => _i34.DiscountBloc(gh<_i25.DiscountRepository>()));
    gh.factory<_i35.OrderBloc>(
        () => _i35.OrderBloc(gh<_i30.OrderRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i36.RegisterModule {}
