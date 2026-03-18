import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class LoginRepository {
  Future<Either<Failure, String>> userLogin(String phone, String password);
}
