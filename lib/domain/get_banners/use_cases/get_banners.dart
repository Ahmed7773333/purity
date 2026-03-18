import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_banners/repositories/get_banners_reposiory.dart';

import '../../../core/entities_models/banner/banner_slider.dart';

class GetBannersUseCase {
  final GetBannersRepository repository;
  GetBannersUseCase({
    required this.repository,
  });

  Future<Either<Failure, BannerSlider>> call() async {
    return await repository.getBanners();
  }
}
