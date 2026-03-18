import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/reset_password/repositories/reset_password_reposiory.dart';

class ResetPasswordUseCase {
  final ResetPasswordRepository repository;
  ResetPasswordUseCase({
    required this.repository,
  });

  Future<Either<Failure, String>> call(String phone, String password) async {
    return await repository.resetPassword(phone, password);
  }
}
