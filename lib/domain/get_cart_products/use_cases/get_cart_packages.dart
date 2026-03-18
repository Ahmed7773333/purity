import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_packages_reposiory.dart';

class GetCartPackagesUseCase {
  final GetCartPackagesRepository repository;
  GetCartPackagesUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<PackagesCart>>> call(int userId) async {
    return await repository.getCartPackages(userId);
  }
}
