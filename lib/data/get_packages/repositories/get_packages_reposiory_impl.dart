import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/core/entities_models/package/package_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_packages/data_sources/get_packages_remote_data.dart';
import 'package:purity/domain/get_packages/repositories/get_packages_reposiory.dart';

import '../../../core/entities_models/oil_package/package_model.dart';

class GetPackagesRepositoryImpl implements GetPackagesRepository {
  final GetPackagesRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetPackagesRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Package>>> getPackages() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<PackageModel> packages =
            await remoteDataSource.getPackages();
        return Right(packages);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<OilPackage>>> getOilPackages() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<OilPackage> packages =
            await remoteDataSource.getOilPackages();
        return Right(packages);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
