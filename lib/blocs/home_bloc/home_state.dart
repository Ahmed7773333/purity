// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class LoadedState extends HomeState {
  final BannerSlider banners;
  final List<Product> products;
  final List<Product> featureProducts;
  final List<Category> categories;
  final int selectedCategory;
  const LoadedState({
    required this.products,
    required this.featureProducts,
    required this.categories,
    required this.banners,
    required this.selectedCategory,
  });
  LoadedState copyWith(int? selectedCategory) {
    return LoadedState(
      products: products,
      featureProducts: featureProducts,
      categories: categories,
      banners: banners,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class LoadingState extends HomeState {}

class ErrorBannersState extends HomeState {
  final String message;
  const ErrorBannersState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class ErrorProductsState extends HomeState {
  final String message;
  const ErrorProductsState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
