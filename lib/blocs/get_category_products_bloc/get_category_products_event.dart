part of 'get_category_products_bloc.dart';

abstract class GetCategoryProductsEvent extends Equatable {
  const GetCategoryProductsEvent();

  @override
  List<Object> get props => [];
}

class GetCategoryProductsDataEvent extends GetCategoryProductsEvent {
  final String categoryId;

  const GetCategoryProductsDataEvent({required this.categoryId});

  @override
  List<Object> get props => [categoryId];
}
