part of 'get_orders_bloc.dart';

abstract class GetOrdersState extends Equatable {
  const GetOrdersState();
  
  @override
  List<Object> get props => [];
}

class GetOrdersInitial extends GetOrdersState {}

class LoadingOrdersState extends GetOrdersState {}

class LoadedOrdersState extends GetOrdersState {
  final List<Orders> orders;
  const LoadedOrdersState({required this.orders});

  @override
  List<Object> get props => [orders];
}

class ErrorOrdersState extends GetOrdersState {
  final String message;
  const ErrorOrdersState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
