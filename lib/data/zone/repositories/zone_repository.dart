import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/entities_models/zone/zone_model.dart';
import 'package:dartz/dartz.dart';
import 'package:purity/data/zone/data_sources/zone_remote_data.dart';

abstract class ZoneRepository {
  Future<Either<Failure, List<ZoneModel>>> getAllZones();
}

class ZoneRepositoryImpl implements ZoneRepository {
  final ZoneRemoteData remoteData;

  ZoneRepositoryImpl({required this.remoteData});

  @override
  Future<Either<Failure, List<ZoneModel>>> getAllZones() async {
    try {
      final zones = await remoteData.getAllZones();
      return Right(zones);
    } catch (e) {
      return Left(ServerFailure()); // Or proper error handling
    }
  }
}
