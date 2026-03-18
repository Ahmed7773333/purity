import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/product/product.dart';

class Cart extends Equatable {
  final int id;
  final int userId;
  final int productId;
  final int productNum;
  final Product product;
  final String createdAt;
  final String? modifiedAt;
  final String? deletedAt;
  final String isGift;

  const Cart({
    required this.id,
    required this.userId,
    required this.productId,
    required this.productNum,
    required this.product,
    required this.createdAt,
    required this.isGift,
    this.modifiedAt,
    this.deletedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        productId,
        productNum,
        product,
        createdAt,
        isGift,
        modifiedAt,
        deletedAt,
      ];
}
