import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_package_reposiory.dart';

class AddPackageToCartUseCase {
  final AddPackageToCartRepository repository;
  AddPackageToCartUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(
      int userId, int packageId, int packageNum) async {
    return await repository.addPackageToCart(userId, packageId, packageNum);
  }
}
