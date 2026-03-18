import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class AddPackageToCartRepository {
  Future<Either<Failure, bool>> addPackageToCart(
      int userId, int packageId, int packageNum);
}
