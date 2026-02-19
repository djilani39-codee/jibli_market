import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/exceptions.dart';
import '../../../models/failure.dart';
import '../../../models/product.dart';
import '../data_sources/remote_data_source/product_remote_datasource.dart';

// @lazySingleton
class ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepository(this._remoteDataSource);

  Future<Either<Failure, List<Offer>>> getProductsOfMarket({
    required String market,
    required String category,
  }) async {
    try {
      final products = await _remoteDataSource.getProducts(
        market: market,
        category: category,
      );
      return Right(products);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }

  Future<Either<Failure, Offer>> getProduct(String productId) async {
    try {
      final product = await _remoteDataSource.getProduct(productId);
      return Right(product);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }

  Future<Either<Failure, List<Offer>>> getOffersList() async {
    try {
      final products = await _remoteDataSource.getOffers();

      return Right(products);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }

  Future<Either<Failure, List<Offer>>> getFeaturedProductsOfMarket({
    required String marketId,
  }) async {
    try {
      final featuredProducts =
          await _remoteDataSource.getFeaturedProductsOfMarket(
        marketId: marketId,
      );
      return Right(featuredProducts);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }
}
