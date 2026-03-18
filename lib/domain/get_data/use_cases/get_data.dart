import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_data/repositories/get_data_reposiory.dart';

class GetDataUseCase {
  final GetDataRepository repository;
  GetDataUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(String success) async {
    return await repository.getData(success);
  }
}
