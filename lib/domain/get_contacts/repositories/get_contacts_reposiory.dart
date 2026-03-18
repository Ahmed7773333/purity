import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/contact/contact.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetContactsRepository {
  Future<Either<Failure, List<Contact>>> getContacts();
}
