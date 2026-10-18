// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce_flutter/hive_flutter.dart' as _i919;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:market/app/infrastructure/data_sources/local_data_source/discount_local_datasource.dart'
    as _i217;
import 'package:market/app/locator.dart' as _i510;
import 'package:market/core/controllers/location_controller.dart' as _i368;
import 'package:market/data/local_data_source/auth_data_source.dart' as _i919;
import 'package:market/data/local_data_source/cart_Utils.dart' as _i751;
import 'package:market/data/local_data_source/discount_local_data_source.dart'
    as _i168;
import 'package:market/data/local_data_source/local_data_source.dart' as _i1028;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i919.Box<dynamic>>(
      () => registerModule.box(),
      preResolve: true,
    );
    gh.singleton<_i368.LocationController>(() => _i368.LocationController());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => registerModule.flutterSecureStorage);
    gh.lazySingleton<_i973.InternetConnectionChecker>(
        () => registerModule.internetConnectionChecker);
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i1028.LocalDataSource>(
        () => registerModule.localDataSource);
    gh.lazySingleton<_i919.AuthUtils>(() => _i919.AuthUtils());
    gh.lazySingleton<_i751.CartUtils>(() => _i751.CartUtils());
    gh.lazySingleton<_i217.DiscountLocalDataSource>(
        () => _i217.DiscountLocalDataSource(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i168.DiscountStorageController>(() =>
        _i168.DiscountStorageController(gh<_i558.FlutterSecureStorage>()));
    return this;
  }
}

class _$RegisterModule extends _i510.RegisterModule {}
