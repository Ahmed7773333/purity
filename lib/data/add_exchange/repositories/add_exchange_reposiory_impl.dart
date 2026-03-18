import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/add_exchange/data_sources/add_exchange_remote_data.dart';
import 'package:purity/domain/add_exchange/repositories/add_exchange_reposiory.dart';

class AddExchangeRepositoryImpl implements AddExchangeRepository {
  final AddExchangeRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  AddExchangeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> addExchange(AddExchangeRequest exchange) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool added = await remoteDataSource.addExchange(exchange);
        return Right(added);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
