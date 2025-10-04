import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/data_sources/remote_data_source/marketCategory_remote_datasource.dart';
import 'package:market/app/infrastructure/models/address.dart';
import 'package:market/app/infrastructure/models/market_category.dart';
import 'package:market/app/infrastructure/models/wheel_state.dart';
import 'package:market/config/constants/keys.dart';

import '../../../config/error/exceptions.dart';
import '../../application/location_bloc/location_bloc.dart';
import '../models/failure.dart';

@lazySingleton
class MarketCategoryRepository {
  final MarketCategoryRemoteDataSource _marketCategoryRemoteDataSource;

  MarketCategoryRepository(this._marketCategoryRemoteDataSource);

  Future<Either<Failure, ResponseMarketCategory>> getMarketCategories() async {
    try {
      Address? address;
      final either = await getCurrentAddress();
      if (kDebugMode) {
        address = Address()
          ..latitude = 33.3948505
          ..longitude = 6.8610528;
      } else {
        address = either.fold(
          (failure) => null,
          (address) => address,
        );
      }
      final categories =
          await _marketCategoryRemoteDataSource.getCategories(address: address);
      return Right(categories);
    } on AppClosedException catch (e) {
      return Left(AppClosed(e.cause));
    } on ServerException {
      return Left(ServerFailure(null));
    } catch (e) {
      return Left(ServerFailure(null));
    }
  }
}

@singleton
class SettingsRepository {
  final MarketCategoryRemoteDataSource _marketCategoryRemoteDataSource;
  final FlutterSecureStorage _secureStorage;

  SettingsRepository(
      this._marketCategoryRemoteDataSource, this._secureStorage) {
    // _loadWheelState();
  }

  ValueNotifier<WheelState?> wheelState = ValueNotifier(null);
  ValueNotifier<String?> phoneNumber = ValueNotifier(null);

// void _loadWheelState() async {
//   String? json = await _secureStorage.read(
//     key: Keys.WheelPoints,
//     aOptions: const AndroidOptions(encryptedSharedPreferences: true),
//   );
//   if (json == null) return;
//
//   wheelState.value = WheelState.formJson(jsonDecode(json));
// }
}
