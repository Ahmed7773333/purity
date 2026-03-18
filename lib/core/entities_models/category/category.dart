import 'package:purity/core/entities_models/category/sub_category.dart';

class Category {
  final int id;
  final String name;
  final String? description;
  final List<SubCategory> subCategories;

  const Category({
    required this.id,
    required this.name,
    this.description,
    this.subCategories = const [],
  });
}
