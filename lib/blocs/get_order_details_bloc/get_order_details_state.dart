part of 'get_order_details_bloc.dart';

abstract class GetOrderDetailsState extends Equatable {
  const GetOrderDetailsState();

  @override
  List<Object> get props => [];
}

class GetOrderDetailsInitial extends GetOrderDetailsState {}

class GetOrderDetailsLoading extends GetOrderDetailsState {}

class GetOrderDetailsLoaded extends GetOrderDetailsState {
  final OrderDetailsResponse orderDetails;

  const GetOrderDetailsLoaded({required this.orderDetails});

  @override
  List<Object> get props => [orderDetails];
}

class GetOrderDetailsError extends GetOrderDetailsState {
  final String message;

  const GetOrderDetailsError({required this.message});

  @override
  List<Object> get props => [message];
}
