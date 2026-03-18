import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetDataRepository {
  Future<Either<Failure, bool>> getData(String success) ;
}
