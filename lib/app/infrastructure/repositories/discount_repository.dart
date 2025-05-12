import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/data_sources/local_data_source/discount_local_datasource.dart';
import 'package:market/app/infrastructure/models/failure.dart';
import 'package:market/app/infrastructure/models/product_order.dart';

import '../models/gift.dart';
import '../models/order.dart' as order;

@lazySingleton
class DiscountRepository {
  final DiscountLocalDataSource _discountLocalDataSource;

  DiscountRepository(this._discountLocalDataSource);

  Future<Either<Failure, int>> getPoints(List<order.Order> orders) async {
    final latestSpinDate = await _discountLocalDataSource.getSpinDate();

    try {
      if (latestSpinDate != null) {
        var formattedDate = DateTime.parse(latestSpinDate);
        int points = await _discountLocalDataSource.getPoints();

        for (var order in orders) {
          if (order.orderStatus!.status! == 'تم التوصيل' &&
              order.dateTime!.isAfter(formattedDate)) {
            points = points + (order.productOrders!.getTotalPrice() ~/ 10);
          }
        }
        return Right(points);
      } else {
        await _discountLocalDataSource.saveSpinDate(DateTime.now());
        return const Right(0);
      }
    } catch (e) {
      return Left(StorageFailure(''));
    }
  }

  Future<Either<Failure, Reward>> saveReward(
    Reward reward,
    int points,
  ) async {
    try {
      await _discountLocalDataSource.saveReward(reward);
      await _discountLocalDataSource.saveSpinDate(DateTime.now());
      await _discountLocalDataSource.savePoints(points - 700);
      return Right(reward);
    } catch (e) {
      return Left(StorageFailure(''));
    }
  }

  Future<Either<Failure, Unit>> deleteReward() async {
    try {
      await _discountLocalDataSource.deleteReward();

      return const Right(unit);
    } catch (e) {
      return Left(StorageFailure(''));
    }
  }

  Future<Reward?> getReward() async {
    final reward = await _discountLocalDataSource.getReward();
    if (reward != null) {
      return reward;
    } else {
      return null;
    }
  }
}
