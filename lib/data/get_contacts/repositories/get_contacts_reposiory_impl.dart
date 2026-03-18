import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/contact/contact.dart';
import 'package:purity/core/entities_models/contact/contact_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_contacts/data_sources/get_contacts_remote_data.dart';
import 'package:purity/domain/get_contacts/repositories/get_contacts_reposiory.dart';

class GetContactsRepositoryImpl implements GetContactsRepository {
  final GetContactsRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetContactsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Contact>>> getContacts() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<ContactModel> cartProducts =
            await remoteDataSource.getContacts();
        return Right(cartProducts);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
