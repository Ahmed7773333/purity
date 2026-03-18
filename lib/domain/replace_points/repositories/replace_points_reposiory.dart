import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class ReplacePointsRepository {
  Future<Either<Failure, bool>> replacePoints(
      int userId, String type, double value);
}
