import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/entities_models/category/sub_category_model.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.name,
    super.description,
    super.subCategories = const [],
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    var subList = json['sub_categories'] as List?;
    List<SubCategoryModel> subs = subList != null
        ? subList.map((i) => SubCategoryModel.fromJson(i)).toList()
        : [];
    return CategoryModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      subCategories: subs,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      // 'sub_categories': subCategories.map((e) => (e as SubCategoryModel).toJson()).toList(), // Optional if needed
    };
  }
}
