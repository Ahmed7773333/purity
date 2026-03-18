import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String image;
  final String description;
  final double price;
  final double discount;
  final int categoryId;
  final dynamic qua;

  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.discount,
    required this.categoryId,
    required this.qua,
  });

  @override
  List<Object?> get props => [
        id,
        image,
        name,
        description,
        discount,
        price,
        categoryId,
    qua
      ];
}
