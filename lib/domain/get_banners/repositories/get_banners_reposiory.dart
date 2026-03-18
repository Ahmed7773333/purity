import 'package:dartz/dartz.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

import '../../../core/entities_models/banner/banner_slider.dart';

abstract class GetBannersRepository {
  Future<Either<Failure, BannerSlider>> getBanners();
}
