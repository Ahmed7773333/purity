import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

import '../../../core/entities_models/oil_package/package_model.dart';

abstract class GetPackagesRepository {
  Future<Either<Failure, List<Package>>> getPackages();
  Future<Either<Failure, List<OilPackage>>> getOilPackages();
}
