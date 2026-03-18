// ignore_for_file: must_be_immutable

import 'dart:convert';

import 'package:purity/core/entities_models/package/package.dart';

class PackageModel extends Package {
  PackageModel({
    required super.id,
    required super.name,
    required super.image,
    required super.oilQuantity,
    required super.active,
    required super.products,
    required super.price,
    required super.discount,
    required super.color,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'image': image,
      'oil_quantity': oilQuantity,
      'active': active,
      'products': products,
      'price': price,
      'discount': discount,
      'color': color,
    };
  }

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: int.parse(json['id'].toString()),
      name: json['name'],
      image: json['image'],
      active: json["active"],
      oilQuantity: int.parse(json['oil_quantity'].toString()),
      products: jsonDecode(jsonEncode(json['products'])),
      price: double.parse(json['price'].toString()),
      discount: json['discount'] != null
          ? double.parse(json['discount'].toString())
          : 0.0,
      color: json["color"],
    );
  }
}
