import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/order/order.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_orders/repositories/get_orders_reposiory.dart';

class GetOrdersUseCase {
  final GetOrdersRepository repository;
  GetOrdersUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Orders>>> call(int userId) async {
    return await repository.getOrders(userId);
  }
}
