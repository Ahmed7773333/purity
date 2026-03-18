import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/info/info_model.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_info/repositories/get_info_repository.dart';

class GetInfoUseCase {
  final GetInfoRepository repository;

  GetInfoUseCase({required this.repository});

  Future<Either<Failure, InfoResponse>> call() async {
    return await repository.getInfo();
  }
}
