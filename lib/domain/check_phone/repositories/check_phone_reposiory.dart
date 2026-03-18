import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class CheckPhoneRepository {
  Future<Either<Failure, String>> checkPhone(String phone);
}
