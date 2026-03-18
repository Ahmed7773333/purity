import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/data/reset_password/data_sources/reset_password_remote_data.dart';
import 'package:purity/domain/reset_password/repositories/reset_password_reposiory.dart';

class ResetPasswordRepositoryImpl implements ResetPasswordRepository {
  final ResetPasswordRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  ResetPasswordRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, String>> resetPassword(String phone, String password) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final Map<dynamic, dynamic> responseBody =
            await remoteDataSource.resetPassword(phone, password);
        String? token = responseBody['token'];
        String? user = json.encode(responseBody['user']);
        if (token != null) {
          LocalData.data.cacheUserToken(token);
          LocalData.data.cacheUser(user);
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
