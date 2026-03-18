// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

class Package extends Equatable {
  final int id;
  final String name;
  final String image;
  final int oilQuantity;
  final dynamic active;
  final List products;
  final double price;
  final double discount;
  String? color;
  Package({
    required this.id,
    required this.name,
    required this.image,
    required this.oilQuantity,
    required this.active,
    required this.products,
    required this.price,
    required this.discount,
    required this.color,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    image,
    oilQuantity,
    active,
    products,
    price,
    discount,
    color
  ];
}
