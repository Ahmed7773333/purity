import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/entities_models/product/products_categories.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_products/data_sources/get_products_remote_data.dart';
import 'package:purity/domain/get_products/repositories/get_products_reposiory.dart';

class GetProductsRepositoryImpl implements GetProductsRepository {
  final GetProductsRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetProductsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, ProductsCategories>> getProducts() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final ProductsCategories productsCategories =
            await remoteDataSource.getProducts();
        return Right(productsCategories);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getWheelProducts() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<ProductModel> productModels =
            await remoteDataSource.getWheelProducts();
        return Right(productModels);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getFeatureProducts() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<ProductModel> productModels =
            await remoteDataSource.getFeatureProducts();
        return Right(productModels);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getCategoryProducts(
      {required String categoryId}) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final productsCategories = await remoteDataSource.getProducts();
        final List<ProductModel> productModels = productsCategories.products
            .where((element) => element.categoryId.toString() == categoryId)
            .cast<ProductModel>()
            .toList();
        return Right(productModels);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
