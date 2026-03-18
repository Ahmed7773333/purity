import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/contact/contact.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_contacts/repositories/get_contacts_reposiory.dart';

class GetContactsUseCase {
  final GetContactsRepository repository;
  GetContactsUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Contact>>> call() async {
    return await repository.getContacts();
  }
}
