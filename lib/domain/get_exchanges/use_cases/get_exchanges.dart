import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_exchanges/repositories/get_exchanges_reposiory.dart';

class GetExchangesUseCase {
  final GetExchangesRepository repository;
  GetExchangesUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Exchange>>> call(int userId) async {
    return await repository.getExchanges(userId);
  }
}
