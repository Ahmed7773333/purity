import 'package:equatable/equatable.dart';

class OilPackage extends Equatable {
  final String id;
  final String name;
  final String price;

  final String canNum;
  final String oilNum;
  final String plasticNum;

  const OilPackage({
    required this.id,
    required this.name,
    required this.price,
    required this.canNum,
    required this.oilNum,
    required this.plasticNum,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        plasticNum,
        oilNum,
        canNum,
        price,
      ];
}
