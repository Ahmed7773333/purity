import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/data/check_phone/data_sources/check_phone_remote_data.dart';
import 'package:purity/domain/check_phone/repositories/check_phone_reposiory.dart';

class CheckPhoneRepositoryImpl implements CheckPhoneRepository {
  final CheckPhoneRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  CheckPhoneRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, String>> checkPhone(String phone) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final Map<dynamic, dynamic> responseBody =
            await remoteDataSource.checkPhone(phone);
        String? token = responseBody['token'];
        if (token != null) {
          LocalData.data.cacheUserToken(token);
          return Right(token);
        } else {
          return Left(
              ErrorFailure(message: responseBody['message'] ?? responseBody));
        }
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
