import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/get_banners/data_sources/get_banners_remote_data.dart';
import 'package:purity/domain/get_banners/repositories/get_banners_reposiory.dart';

import '../../../core/entities_models/banner/banner_slider.dart';

class GetBannersRepositoryImpl implements GetBannersRepository {
  final GetBannersRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  GetBannersRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, BannerSlider>> getBanners() async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final BannerSlider banners = await remoteDataSource.getBanners();
        return Right(banners);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
