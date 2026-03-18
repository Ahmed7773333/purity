import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/replace_points/repositories/replace_points_reposiory.dart';

class ReplacePointsUseCase {
  final ReplacePointsRepository repository;
  ReplacePointsUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(
      int userId, String type, double value) async {
    return await repository.replacePoints(userId, type, value);
  }
}
