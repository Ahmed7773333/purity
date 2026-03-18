import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/products_categories.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_products/repositories/get_products_reposiory.dart';

import '../../../core/entities_models/product/product_model.dart';

class GetProductsUseCase {
  final GetProductsRepository repository;
  GetProductsUseCase({
    required this.repository,
  });

  Future<Either<Failure, ProductsCategories>> call() async {
    return await repository.getProducts();
  }

  Future<Either<Failure, List<ProductModel>>> getWheelProducts() async {
    return await repository.getWheelProducts();
  }

  Future<Either<Failure, List<ProductModel>>> getFeatureProducts() async {
    return await repository.getFeatureProducts();
  }
}
