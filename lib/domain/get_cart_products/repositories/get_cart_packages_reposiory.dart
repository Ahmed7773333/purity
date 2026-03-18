import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetCartPackagesRepository {
  Future<Either<Failure, List<PackagesCart>>> getCartPackages(int userId);
}
