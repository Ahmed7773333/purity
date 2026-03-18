import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_cart_reposiory.dart';

class AddProductToCartUseCase {
  final AddProductToCartRepository repository;
  AddProductToCartUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(
      int userId, int productId, int productNum) async {
    return await repository.addProductToCart(userId, productId, productNum);
  }
}
