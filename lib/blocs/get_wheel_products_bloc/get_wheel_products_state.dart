part of 'get_wheel_products_bloc.dart';

abstract class GetWheelProductsState extends Equatable {
  const GetWheelProductsState();
}

class GetWheelProductsInitial extends GetWheelProductsState {
  @override
  List<Object> get props => [];
}



class LoadingWheelState extends GetWheelProductsState{
  @override
  List<Object> get props => [];
}

class ErrorProductsState extends GetWheelProductsState{
  final String message;

  const ErrorProductsState({required this.message});

  @override
  List<Object> get props => [message];
}

class UpdateProductsState extends GetWheelProductsState{
  final String message;

  const UpdateProductsState({required this.message});

  @override
  List<Object> get props => [message];
}

class LoadedWheelState extends GetWheelProductsState{
  final List<ProductModel> products;

  const LoadedWheelState({required this.products});

  @override
  List<Object> get props => [products];
}