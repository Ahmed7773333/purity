import 'package:purity/core/entities_models/product/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.image,
    required super.price,
    required super.discount,
    required super.categoryId,
    required super.qua,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'price': price,
      'discount': discount,
      'category_id': categoryId,
      'qua': qua,
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: int.parse(json['id'].toString()),
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: double.parse(json['price'].toString()),
      discount: json['discount'] != null
          ? double.parse(json['discount'].toString())
          : 0.0,
      categoryId: int.parse(json['category_id'].toString()),
qua: json['qua']
    );
  }
}
