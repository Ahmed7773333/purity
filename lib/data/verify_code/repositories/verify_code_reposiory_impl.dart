import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/verify_code/data_sources/verify_code_remote_data.dart';
import 'package:purity/domain/verify_code/repositories/verify_code_reposiory.dart';

class VerifyCodeRepositoryImpl implements VerifyCodeRepository {
  final VerifyCodeRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  VerifyCodeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, bool>> verifyCode(
      String token, String verifyCode) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final bool verified =
            await remoteDataSource.verifyCode(token, verifyCode);
        return Right(verified);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
