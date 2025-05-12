import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:market/config/error/exceptions.dart';

import '../data_sources/remote_data_source/product_remote_datasource.dart';
import '../models/failure.dart';
import '../models/product.dart';

@lazySingleton
class ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepository(this._remoteDataSource);

  Future<Either<Failure, List<Product>>> getProductsOfMarket({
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

  Future<Either<Failure, Product>> getProduct(String productId) async {
    try {
      final product = await _remoteDataSource.getProduct(productId);
      return Right(product);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }

  Future<Either<Failure, List<Product>>> getOffersList() async {
    try {
      final products = await _remoteDataSource.getOffers();

      return Right(products);
    } on ServerException {
      return Left(ServerFailure(''));
    }
  }

  Future<Either<Failure, List<Product>>> getFeaturedProductsOfMarket({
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
