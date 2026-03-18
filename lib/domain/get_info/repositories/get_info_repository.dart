import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/info/info_model.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetInfoRepository {
  Future<Either<Failure, InfoResponse>> getInfo();
}
