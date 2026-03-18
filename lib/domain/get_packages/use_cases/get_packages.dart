import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_packages/repositories/get_packages_reposiory.dart';

import '../../../core/entities_models/oil_package/package_model.dart';

class GetPackagesUseCase {
  final GetPackagesRepository repository;
  GetPackagesUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Package>>> call() async {
    return await repository.getPackages();
  }

  Future<Either<Failure, List<OilPackage>>> oilPackages() async {
    return await repository.getOilPackages();
  }
}
