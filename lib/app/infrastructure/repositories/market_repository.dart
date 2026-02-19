import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:market/app/infrastructure/data_sources/remote_data_source/market_remote_datasource.dart';

import '../../../core/error/exceptions.dart';
import '../../../models/failure.dart';
import '../../../models/market.dart';


// @lazySingleton
class MarketRepository {
  final MarketRemoteDataSource _marketRemoteDataSource;
  final InternetConnectionChecker _internetConnectionChecker;

  MarketRepository(
      this._marketRemoteDataSource, this._internetConnectionChecker);

  Future<Either<Failure, List<Market>>> getAllMarkets() async {
    final hasConnection = await _internetConnectionChecker.hasConnection;

    if (hasConnection) {
      try {
        final markets = await _marketRemoteDataSource.getMarkets();
        return Right(markets);
      } on ServerException {
        return Left(ServerFailure('Server error'));
      }
    } else {
      return Left(ConnectionFailure('No connection'));
    }
  }
}
