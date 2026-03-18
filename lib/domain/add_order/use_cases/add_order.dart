import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/add_order/repositories/add_order_reposiory.dart';

class AddOrderUseCase {
  final AddOrderRepository repository;
  AddOrderUseCase({
    required this.repository,
  });

  Future<Either<Failure, int>> call(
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
    return await repository.addOrder(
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
  }
}
