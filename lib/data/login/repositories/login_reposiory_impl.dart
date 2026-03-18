import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/data/login/data_sources/login_remote_data.dart';
import 'package:purity/domain/login/repositories/login_reposiory.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, String>> userLogin(
      String phone, String password) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final Map<dynamic, dynamic> responseBody =
            await remoteDataSource.userLogin(phone, password);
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
