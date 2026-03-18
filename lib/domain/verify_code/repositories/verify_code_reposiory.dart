import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class VerifyCodeRepository {
  Future<Either<Failure, bool>> verifyCode(String token, String verifyCode) ;
}
