import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/signup/repositories/signup_reposiory.dart';

class UserSignupUseCase {
  final SignupRepository repository;
  UserSignupUseCase({
    required this.repository,
  });

  Future<Either<Failure, String>> call(String name, String phone, String password, String inviteCode) async {
    return await repository.userSignup(name, phone, password, inviteCode);
  }
}
