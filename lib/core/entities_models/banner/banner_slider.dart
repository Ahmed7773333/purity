

import 'package:equatable/equatable.dart';


class BannerSlider extends Equatable {

  final List<dynamic> banner;
  final List<dynamic> slider;

  const BannerSlider({
    required this.banner,
    required this.slider,
  });

  @override
  List<Object?> get props => [banner, slider];
}
