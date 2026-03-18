import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_orders/repositories/get_orders_reposiory.dart';

class GetOrderDetailsUseCase {
  final GetOrdersRepository repository;

  GetOrderDetailsUseCase({required this.repository});

  Future<Either<Failure, OrderDetailsResponse>> call(int orderId) async {
    return await repository.getOrderDetails(orderId);
  }
}
