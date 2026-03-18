import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class SignupRepository {
  Future<Either<Failure, String>> userSignup(
    String name,
    String phone,
    String password,
    String inviteCode,
  );
}
