import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/entities_models/product/product.dart';

class ProductsCategories extends Equatable {
  final List<Product> products;
  final List<Category> categories;

  const ProductsCategories({
    required this.products,
    required this.categories,
  });

  @override
  List<Object?> get props => [products, categories];
}
