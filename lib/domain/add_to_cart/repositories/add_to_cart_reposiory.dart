import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class AddProductToCartRepository {
  Future<Either<Failure, bool>> addProductToCart(
    int userId,
    int productId,
    int productNum,
  );
}
