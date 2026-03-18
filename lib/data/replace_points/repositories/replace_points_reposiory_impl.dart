import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/replace_points/data_sources/replace_points_remote_data.dart';
import 'package:purity/domain/replace_points/repositories/replace_points_reposiory.dart';

class ReplacePointsRepositoryImpl implements ReplacePointsRepository {
  final ReplacePointsRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  ReplacePointsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> replacePoints(
      int userId, String type, double value) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool success =
            await remoteDataSource.replacePoints(userId, type, value);
        return Right(success);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
