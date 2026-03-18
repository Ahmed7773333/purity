import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/order/order.dart';
import 'package:purity/core/entities_models/order/order_model.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_orders/data_sources/get_orders_remote_data.dart';
import 'package:purity/domain/get_orders/repositories/get_orders_reposiory.dart';

class GetOrdersRepositoryImpl implements GetOrdersRepository {
  final GetOrdersRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetOrdersRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Orders>>> getOrders(int userId) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<OrderModel> cartProducts =
            await remoteDataSource.getOrders(userId);
        return Right(cartProducts);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, OrderDetailsResponse>> getOrderDetails(
      int orderId) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final result = await remoteDataSource.getOrderDetails(orderId);
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
