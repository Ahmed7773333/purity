part of 'get_order_details_bloc.dart';

abstract class GetOrderDetailsEvent extends Equatable {
  const GetOrderDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetOrderDetailsEventStart extends GetOrderDetailsEvent {
  final int orderId;
  const GetOrderDetailsEventStart({required this.orderId});

  @override
  List<Object> get props => [orderId];
}
