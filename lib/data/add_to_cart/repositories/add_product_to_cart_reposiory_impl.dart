import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/add_to_cart/data_sources/add_product_to_cart_remote_data.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_cart_reposiory.dart';

class AddProductToCartRepositoryImpl implements AddProductToCartRepository {
  final AddProductToCartRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  AddProductToCartRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> addProductToCart(
      int userId, int productId, int productNum) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool isAdded = await remoteDataSource.addProductToCart(
            userId, productId, productNum);
        return Right(isAdded);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
