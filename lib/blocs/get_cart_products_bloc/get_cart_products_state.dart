// ignore_for_file: must_be_immutable

part of 'get_cart_products_bloc.dart';

abstract class GetCartProductsState extends Equatable {
  const GetCartProductsState();

  @override
  List<Object> get props => [];
}

// Get
class GetCartProductsInitial extends GetCartProductsState {}

class LoadingCartProductsState extends GetCartProductsState {}

class LoadedCartProductsState extends GetCartProductsState {
  final List<Cart> cartProducts;
  final double totalProductsPrice;
  final int totalProductsNum;
  final List<PackagesCart> cartPackages;
  final double totalPackagesPrice;
  final int totalPackagesNum;
  const LoadedCartProductsState({
    required this.cartProducts,
    required this.totalProductsPrice,
    required this.totalProductsNum,
    required this.cartPackages,
    required this.totalPackagesPrice,
    required this.totalPackagesNum,
  });

  @override
  List<Object> get props => [cartProducts];
}

class ErrorCartProductsState extends GetCartProductsState {
  final String message;
   int? id;
   ErrorCartProductsState({
    required this.message,
     this.id,
  });

  @override
  List<Object> get props => [message];
}

// Add P
class LoadingAddProductToCartState extends GetCartProductsState {
  final int productId;
  const LoadingAddProductToCartState({required this.productId});
}

class AddedProductToCartState extends GetCartProductsState {
  final int productId;
  const AddedProductToCartState({required this.productId});
}

// Add O

class LoadingAddPackageToCartState extends GetCartProductsState {
  final int packageId;
  const LoadingAddPackageToCartState({required this.packageId});
}

class AddedPackageToCartState extends GetCartProductsState {
  final int packageId;
  const AddedPackageToCartState({required this.packageId});
}

// Update O
class LoadingUpdatePackageToCartState extends GetCartProductsState {
  final int packageId;
  const LoadingUpdatePackageToCartState({required this.packageId});
}

class UpdatedPackageToCartState extends GetCartProductsState {
  final int packageId;
  const UpdatedPackageToCartState({
    required this.packageId,
  });
}

// Update P
class LoadingUpdateProductToCartState extends GetCartProductsState {
  final int productId;
  const LoadingUpdateProductToCartState({required this.productId});
}

class UpdatedProductToCartState extends GetCartProductsState {
  final int productId;
  const UpdatedProductToCartState({
    required this.productId,
  });
}
