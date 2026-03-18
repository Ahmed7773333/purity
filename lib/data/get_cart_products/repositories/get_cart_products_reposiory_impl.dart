import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/entities_models/cart/cart_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_cart_products/data_sources/get_cart_products_remote_data.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_products_reposiory.dart';

class GetCartProductsRepositoryImpl implements GetCartProductsRepository {
  final GetCartProductsRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetCartProductsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Cart>>> getCartProducts(int userId) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<CartModel> cartProducts =
            await remoteDataSource.getCartProducts(userId);
        return Right(cartProducts);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
