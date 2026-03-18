import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/add_to_cart/data_sources/add_package_to_cart_remote_data.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_package_reposiory.dart';

class AddPackageToCartRepositoryImpl implements AddPackageToCartRepository {
  final AddPackageToCartRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  AddPackageToCartRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> addPackageToCart(
      int userId, int packageId, int packageNum) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool isAdded = await remoteDataSource.addPackageToCart(
            userId, packageId, packageNum);
        return Right(isAdded);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
