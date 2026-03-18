import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/check_phone/repositories/check_phone_reposiory.dart';

class CheckPhoneUseCase {
  final CheckPhoneRepository repository;
  CheckPhoneUseCase({
    required this.repository,
  });

  Future<Either<Failure, String>> call(String phone) async {
    return await repository.checkPhone(phone);
  }
}
