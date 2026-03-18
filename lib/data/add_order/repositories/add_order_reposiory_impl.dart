import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/add_order/data_sources/add_order_remote_data.dart';
import 'package:purity/domain/add_order/repositories/add_order_reposiory.dart';

class AddOrderRepositoryImpl implements AddOrderRepository {
  final AddOrderRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  AddOrderRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, int>> addOrder(
      int userId,
      String address,
      String city,
      String location,
      String arriveTime,
      String? phone,
      int oil,
      double earn,
      double shippingPrice,
      String zoneId,
      String areaId,
      double requiredUserMoney) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final int remoteCategories = await remoteDataSource.addOrder(
            userId,
            address,
            city,
            location,
            arriveTime,
            phone,
            oil,
            earn,
            shippingPrice,
            zoneId,
            areaId,
            requiredUserMoney);
        return Right(remoteCategories);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
