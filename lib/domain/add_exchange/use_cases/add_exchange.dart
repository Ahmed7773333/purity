import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/add_exchange/repositories/add_exchange_reposiory.dart';

class AddExchangeUseCase {
  final AddExchangeRepository repository;
  AddExchangeUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(AddExchangeRequest exchange) async {
    return await repository.addExchange(exchange);
  }
}
