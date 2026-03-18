import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_cart_products/data_sources/get_cart_packages_remote_data.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_packages_reposiory.dart';

class GetCartPackagesRepositoryImpl implements GetCartPackagesRepository {
  final GetCartPackagesRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetCartPackagesRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PackagesCart>>> getCartPackages(int userId) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<PackagesCartModel> cartPackages =
            await remoteDataSource.getCartPackages(userId);
        return Right(cartPackages);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
