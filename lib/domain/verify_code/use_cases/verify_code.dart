import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/verify_code/repositories/verify_code_reposiory.dart';

class VerifyCodeUseCase {
  final VerifyCodeRepository repository;
  VerifyCodeUseCase({
    required this.repository,
  });

  Future<Either<Failure, bool>> call(String token, String verifyCode) async {
    return await repository.verifyCode(token, verifyCode);
  }
}
