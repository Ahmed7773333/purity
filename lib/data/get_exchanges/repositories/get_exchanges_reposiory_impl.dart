import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/entities_models/exchange/exchange_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_exchanges/data_sources/get_exchanges_remote_data.dart';
import 'package:purity/domain/get_exchanges/repositories/get_exchanges_reposiory.dart';

class GetExchangesRepositoryImpl implements GetExchangesRepository {
  final GetExchangesRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetExchangesRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Exchange>>> getExchanges(int userId) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<ExchangeModel> cartProducts =
            await remoteDataSource.getExchanges(userId);
        return Right(cartProducts);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
