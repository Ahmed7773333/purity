import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_data/data_sources/get_data_remote_data.dart';
import 'package:purity/domain/get_data/repositories/get_data_reposiory.dart';

class GetDataRepositoryImpl implements GetDataRepository {
  final GetDataRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetDataRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> getData(String token) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool success = await remoteDataSource.getData(token);
        return Right(success);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
