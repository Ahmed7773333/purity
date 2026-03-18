import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetExchangesRepository {
  Future<Either<Failure, List<Exchange>>> getExchanges(int userId);
}
