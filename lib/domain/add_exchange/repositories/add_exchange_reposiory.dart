import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class AddExchangeRepository {
  Future<Either<Failure, bool>> addExchange(AddExchangeRequest exchange);
}
