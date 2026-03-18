import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/entities_models/product/product_model.dart';

class CartModel extends Cart {
  const CartModel({
    required super.id,
    required super.userId,
    required super.productId,
    required super.productNum,
    required super.product,
    required super.isGift,
    required super.createdAt,
    super.modifiedAt,
    super.deletedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'product_id': productId,
      'product_num': productNum,
      'createdAt': createdAt,
      'modifiedAt': modifiedAt,
      'deletedAt': deletedAt,
      'is_gift': deletedAt,
    };
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: int.parse(json['id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      productId: int.parse(json['product_id'].toString()),
      productNum: int.parse(json['product_num'].toString()),
      product: ProductModel.fromJson(json['product']),
      createdAt: json['created_at'],
      modifiedAt: json['modified_at'],
      deletedAt: json['deleted_at'],
      isGift: json['is_gift'],
    );
  }
}
