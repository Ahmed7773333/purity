part of 'get_wheel_products_bloc.dart';

abstract class WheelProductsEvent extends Equatable {
  const WheelProductsEvent();
}


class GetWheelProducts extends WheelProductsEvent {

  const GetWheelProducts();

  @override
  List<Object> get props => [];
}
