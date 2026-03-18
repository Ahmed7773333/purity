import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/cart/cart.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/add_to_cart/use_cases/add_package_to_cart.dart';
import 'package:purity/domain/add_to_cart/use_cases/add_product_to_cart.dart';
import 'package:purity/domain/get_cart_products/use_cases/get_cart_packages.dart';
import 'package:purity/domain/get_cart_products/use_cases/get_cart_products.dart';
part 'get_cart_products_event.dart';
part 'get_cart_products_state.dart';

class GetCartProductsBloc
    extends Bloc<GetCartProductsEvent, GetCartProductsState> {
  final GetCartProductsUseCase getAllCartProducts;
  final GetCartPackagesUseCase getAllCartPackages;
  final AddProductToCartUseCase addProductToCart;
  final AddPackageToCartUseCase addPackageToCart;
  GetCartProductsBloc({
    required this.getAllCartProducts,
    required this.getAllCartPackages,
    required this.addProductToCart,
    required this.addPackageToCart,
  }) : super(GetCartProductsInitial()) {
    on<GetCartProductsEvent>((event, emit) async {
      // if (event is InitGetCartProductsEvent) {
      //   emit(GetCartProductsInitial());
      // }
      if (event is GetAllCartProductsEvent) {
        emit(LoadingCartProductsState());
        await getCartItems(
          getAllCartProducts,
          getAllCartPackages,
          event.userId,
          emit,
        );
      }
      if (event is AddToCartEvent) {
        await addPToCart(addProductToCart, emit, event);
        await getCartItems(
          getAllCartProducts,
          getAllCartPackages,
          event.userId,
          emit,
        );
      }
      if (event is AddPackageProductsToCartEvent) {
        await addOToCart(addPackageToCart, emit, event);
        await getCartItems(
          getAllCartProducts,
          getAllCartPackages,
          event.userId,
          emit,
        );
      }
      if (event is UpdatePackageToCartEvent) {
        await updateOInCart(addPackageToCart, getAllCartPackages, emit, event);
        await getCartItems(
          getAllCartProducts,
          getAllCartPackages,
          event.userId,
          emit,
        );
      }
      if (event is UpdateProductToCartEvent) {
        await updatePInCart(addProductToCart, getAllCartProducts, emit, event);
        await getCartItems(
          getAllCartProducts,
          getAllCartPackages,
          event.userId,
          emit,
        );
      }
    });
  }
}

// Get
Future getCartItems(
  GetCartProductsUseCase getAllCartProducts,
  GetCartPackagesUseCase getAllCartPackages,
  int userId,
  Emitter<GetCartProductsState> emit,
) async {
  final getCartProducts = await getAllCartProducts(userId);
  final getCartPackages = await getAllCartPackages(userId);
  await getCartProducts.fold(
    (failure) async {
      emit(ErrorCartProductsState(message: failureToMessage(failure)));
    },
    (cartProducts) async {
      double totalProductsPrice = 0;
      int totalProductsNum = 0;
      for (var p in cartProducts) {
        totalProductsNum += p.productNum;
        if (p.isGift == "0") {
          totalProductsPrice +=
              p.productNum * (p.product.price * (1 - p.product.discount / 100));
        }
      }
      await getCartPackages.fold(
        (failure) async {
          emit(ErrorCartProductsState(message: failureToMessage(failure)));
        },
        (cartPackages) async {
          double totalPackagesPrice = 0;
          int totalPackagesNum = 0;
          for (var o in cartPackages) {
            totalPackagesNum += o.packageNum;
            totalPackagesPrice += o.packageNum *
                (o.package.price * (1 - o.package.discount / 100));
          }
          emit(LoadedCartProductsState(
            cartProducts: cartProducts,
            totalProductsPrice: totalProductsPrice,
            totalProductsNum: totalProductsNum,
            cartPackages: cartPackages,
            totalPackagesPrice: totalPackagesPrice,
            totalPackagesNum: totalPackagesNum,
          ));
        },
      );
    },
  );
}

// Add P

Future addPToCart(AddProductToCartUseCase addProductToCartUseCase,
    Emitter<GetCartProductsState> emit, AddToCartEvent event) async {
  emit(LoadingAddProductToCartState(productId: event.productId));
  final addToCart = await addProductToCartUseCase(
      event.userId, event.productId, event.productNum);
  addToCart.fold(
    (failure) {
      emit(ErrorCartProductsState(
          message: failureToMessage(failure), id: event.productId));
    },
    (added) {
      emit(AddedProductToCartState(productId: event.productId));
    },
  );
}

// Add O

Future addOToCart(
    AddPackageToCartUseCase addPackageToCart,
    Emitter<GetCartProductsState> emit,
    AddPackageProductsToCartEvent event) async {
  emit(LoadingAddPackageToCartState(packageId: event.packageId));
  final addToCart =
      await addPackageToCart(event.userId, event.packageId, event.packageNum);
  addToCart.fold(
    (failure) {
      emit(ErrorCartProductsState(message: failureToMessage(failure)));
    },
    (added) {
      emit(AddedPackageToCartState(packageId: event.packageId));
    },
  );
}

// Update O

Future updateOInCart(
    AddPackageToCartUseCase updatePackageToCart,
    GetCartPackagesUseCase getAllCartPackages,
    Emitter<GetCartProductsState> emit,
    UpdatePackageToCartEvent event) async {
  emit(LoadingUpdatePackageToCartState(packageId: event.packageId));
  final updateToCart = await updatePackageToCart(
      event.userId, event.packageId, event.packageNum);
  updateToCart.fold(
    (failure) {
      emit(ErrorCartProductsState(message: failureToMessage(failure)));
    },
    (updateed) {
      emit(UpdatedPackageToCartState(packageId: event.packageId));
    },
  );
}
// Update P

Future updatePInCart(
    AddProductToCartUseCase updateProductToCart,
    GetCartProductsUseCase getAllCartProducts,
    Emitter<GetCartProductsState> emit,
    UpdateProductToCartEvent event) async {
  emit(LoadingUpdateProductToCartState(productId: event.productId));
  final updateToCart = await updateProductToCart(
      event.userId, event.productId, event.productNum);
  updateToCart.fold(
    (failure) {
      emit(ErrorCartProductsState(message: failureToMessage(failure)));
    },
    (updateed) {
      emit(UpdatedProductToCartState(productId: event.productId));
    },
  );
}
