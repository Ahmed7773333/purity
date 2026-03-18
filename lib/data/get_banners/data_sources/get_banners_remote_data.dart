import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/banner/banner_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

import '../../../core/entities_models/banner/banner_slider.dart';

abstract class GetBannersRemoteData {
  Future<BannerSlider> getBanners();
}

class GetBannersRemoteDataImpl extends GetBannersRemoteData {
  final http.Client client;

  GetBannersRemoteDataImpl({
    required this.client,
  });

  @override
  Future<BannerSlider> getBanners() async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getBannersEndPoint),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["banners"] as List;
      final List<dynamic> bannerModels = decodeJson
          .map<dynamic>((json) => SliderModel.fromJson(json))
          .toList();
      final List decodeJson2 = json.decode(response.body)["slider"] as List;
      final List<dynamic> sliderModels = decodeJson2
          .map<dynamic>((json) => BannerModel.fromJson(json))
          .toList();

      return BannerSlider(
        slider: sliderModels,
        banner: bannerModels,
      );
    } else {
      throw ServerException();
    }
  }

}
