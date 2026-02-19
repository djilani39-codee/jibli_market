import 'dart:core';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/data_sources/remote_data_source/product_remote_datasource.dart';

import '../../../core/error/exceptions.dart';
import '../../../models/category.dart';
import '../../../models/failure.dart';
import '../data_sources/remote_data_source/category_remote_datasource.dart';

// @lazySingleton
class CategoryRepository {
  final CategoryRemoteDataSource _categoryRemoteDataSource;
  final ProductRemoteDataSource _productsRemoteDataSource;

  CategoryRepository(
    this._categoryRemoteDataSource,
    this._productsRemoteDataSource,
  );

  // Future<Either<Failure, List<Category>>> getCategoriesOfMarket(
  //     String market) async {
  //   try {
  //     final categories =
  //         await _categoryRemoteDataSource.getCategories(marketId: market);
  //     for (var category in categories) {
  //       var products = await _productsRemoteDataSource.getProducts(
  //         market: market,
  //         category: category.id!,
  //       );
  //       category.foods?.addAll(products);
  //     }
  //     return Right(categories.reversed.toList());
  //   } on ServerException {
  //     return Left(ServerFailure(''));
  //   }
  // }

  Future<Either<Failure, List<Category>>> getCategoriesOfMarket(
      String market) async {
    try {
      var categories =
          await _categoryRemoteDataSource.getCategories(market: market);
      //categories.sort((a, b) => a.order_by!.compareTo(b.order_by!));
      await Future.wait((categories.map((category) async {
        var products = await _productsRemoteDataSource.getProducts(
            market: market, category: category.id!);
        category.foods?.addAll(products);
      }).toList()));
      return Right(categories);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }
}
