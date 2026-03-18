import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetCartProductsRepository {
  Future<Either<Failure, List<Cart>>> getCartProducts(int userId);
}
