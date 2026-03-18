import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_products/repositories/get_products_reposiory.dart';

class GetCategoryProductsUseCase {
  final GetProductsRepository repository;

  GetCategoryProductsUseCase({required this.repository});

  Future<Either<Failure, List<ProductModel>>> call(
      {required String categoryId}) async {
    return await repository.getCategoryProducts(categoryId: categoryId);
  }
}
