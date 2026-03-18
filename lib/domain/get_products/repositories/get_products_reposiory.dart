import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/entities_models/product/products_categories.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetProductsRepository {
  Future<Either<Failure, ProductsCategories>> getProducts();
  Future<Either<Failure, List<ProductModel>>> getWheelProducts();
  Future<Either<Failure, List<ProductModel>>> getFeatureProducts();
  Future<Either<Failure, List<ProductModel>>> getCategoryProducts(
      {required String categoryId});
}
