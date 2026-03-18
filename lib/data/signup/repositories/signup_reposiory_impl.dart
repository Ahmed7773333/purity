import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/core/local_data/local_data.dart';
import 'package:purity/data/signup/data_sources/signup_remote_data.dart';
import 'package:purity/domain/signup/repositories/signup_reposiory.dart';

class SignupRepositoryImpl implements SignupRepository {
  final SignupRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  SignupRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, String>> userSignup(
    String name,
    String phone,
    String password,
    String inviteCode,
  ) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final Map<dynamic, dynamic> responseBody = await remoteDataSource
            .userSignup(name, phone, password, inviteCode);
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
