import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/data/add_address/data_sources/add_address_remote_data.dart';

abstract class AddAddressRepository {
  Future<Either<Failure, bool>> addAddress(int userId, String addressJson);
}

class AddAddressRepositoryImpl implements AddAddressRepository {
  final AddAddressRemoteData remoteData;

  AddAddressRepositoryImpl({required this.remoteData});

  @override
  Future<Either<Failure, bool>> addAddress(
      int userId, String addressJson) async {
    try {
      final result = await remoteData.addAddress(userId, addressJson);
      if (result) {
        return const Right(true);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
