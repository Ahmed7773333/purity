import 'package:purity/core/entities_models/banner/banner.dart';

class BannerModel extends MyBanner {
  const BannerModel({
    required super.id,
    required super.image,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'image': image,
    };
  }

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: int.parse(json['id'].toString()),
      image: json['image'],
    );
  }
}

class SliderModel extends MyBanner {
  const SliderModel({
    required super.id,
    required super.image,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'image': image,
    };
  }

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: int.parse(json['id'].toString()),
      image: json['image'],
    );
  }
}
