import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class AddOrderRepository {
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
      double requiredUserMoney);
}
