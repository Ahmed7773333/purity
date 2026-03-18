import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/order/order.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetOrdersRepository {
  Future<Either<Failure, List<Orders>>> getOrders(int userId);
  Future<Either<Failure, OrderDetailsResponse>> getOrderDetails(int orderId);
}
