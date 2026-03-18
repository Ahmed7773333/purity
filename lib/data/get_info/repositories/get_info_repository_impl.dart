import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/info/info_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_info/data_sources/get_info_remote_data.dart';
import 'package:purity/domain/get_info/repositories/get_info_repository.dart';

class GetInfoRepositoryImpl implements GetInfoRepository {
  final GetInfoRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetInfoRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, InfoResponse>> getInfo() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final remoteInfo = await remoteDataSource.getInfo();
        return Right(remoteInfo);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
