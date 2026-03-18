part of 'get_category_products_bloc.dart';

abstract class GetCategoryProductsState extends Equatable {
  const GetCategoryProductsState();

  @override
  List<Object> get props => [];
}

class GetCategoryProductsInitial extends GetCategoryProductsState {}

class LoadingCategoryProductsState extends GetCategoryProductsState {}

class LoadedCategoryProductsState extends GetCategoryProductsState {
  final List<ProductModel> products;

  const LoadedCategoryProductsState({required this.products});

  @override
  List<Object> get props => [products];
}

class ErrorCategoryProductsState extends GetCategoryProductsState {
  final String message;

  const ErrorCategoryProductsState({required this.message});

  @override
  List<Object> get props => [message];
}
