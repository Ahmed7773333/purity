import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class ResetPasswordRepository {
  Future<Either<Failure, String>> resetPassword(String phone, String password);
}
