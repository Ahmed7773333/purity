part of 'add_order_bloc.dart';

abstract class AddOrderState extends Equatable {
  const AddOrderState();
  
  @override
  List<Object> get props => [];
}

class AddOrderInitial extends AddOrderState {}


class LoadingAddOrderState extends AddOrderState {}

class LoadedAddOrderState extends AddOrderState {
  final int orderNum;
  const LoadedAddOrderState({
    required this.orderNum,
  });

  @override
  List<Object> get props => [orderNum];
}

class ErrorAddOrderState extends AddOrderState {
  final String message;
  const ErrorAddOrderState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
