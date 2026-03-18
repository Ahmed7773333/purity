import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_products_reposiory.dart';

class GetCartProductsUseCase {
  final GetCartProductsRepository repository;
  GetCartProductsUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Cart>>> call(int userId) async {
    return await repository.getCartProducts(userId);
  }
}
