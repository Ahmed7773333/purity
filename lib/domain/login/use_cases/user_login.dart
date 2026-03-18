import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/login/repositories/login_reposiory.dart';

class UserLoginUseCase {
  final LoginRepository repository;
  UserLoginUseCase({
    required this.repository,
  });

  Future<Either<Failure, String>> call(String phone, String password) async {
    return await repository.userLogin(phone, password);
  }
}
