part of 'get_cart_products_bloc.dart';

abstract class GetCartProductsEvent extends Equatable {
  const GetCartProductsEvent();

  @override
  List<Object> get props => [];
}

// Get
class GetAllCartProductsEvent extends GetCartProductsEvent {
  final int userId;
  const GetAllCartProductsEvent({
    required this.userId,
  });
  @override
  List<Object> get props => [userId];
}


// Add P
class AddToCartEvent extends GetCartProductsEvent {
  final int userId;
  final int productId;
  final int productNum;

  const AddToCartEvent({
    required this.userId,
    required this.productId,
    required this.productNum,
  });
}

// Add O

class AddPackageProductsToCartEvent extends GetCartProductsEvent {
  final int userId;
  final int packageId;
  final int packageNum;

  const AddPackageProductsToCartEvent({
    required this.userId,
    required this.packageId,
    required this.packageNum,
  });
}


// Update O
class UpdatePackageToCartEvent extends GetCartProductsEvent {
  final int userId;
  final int packageId;
  final int packageNum;

  const UpdatePackageToCartEvent({
    required this.userId,
    required this.packageId,
    required this.packageNum,
  });
}



class UpdateProductToCartEvent extends GetCartProductsEvent {
  final int userId;
  final int productId;
  final int productNum;

  const UpdateProductToCartEvent({
    required this.userId,
    required this.productId,
    required this.productNum,
  });
}