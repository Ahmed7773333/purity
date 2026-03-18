part of 'get_orders_bloc.dart';

abstract class GetOrdersEvent extends Equatable {
  const GetOrdersEvent();

  @override
  List<Object> get props => [];
}

class GetAllOrdersEvent extends GetOrdersEvent {
  final int userId;
  const GetAllOrdersEvent({required this.userId});

  @override
  List<Object> get props => [userId];
}
