import 'package:purity/core/entities_models/category/sub_category.dart';

class SubCategoryModel extends SubCategory {
  SubCategoryModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.categoryId,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) {
    return SubCategoryModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      imageUrl: json['image'] ?? '',
      categoryId: int.tryParse(json['category_id'].toString()) ?? 0,
    );
  }
}
