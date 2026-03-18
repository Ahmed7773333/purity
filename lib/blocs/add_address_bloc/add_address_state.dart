part of 'add_address_bloc.dart';

abstract class AddAddressState extends Equatable {
  const AddAddressState();

  @override
  List<Object> get props => [];
}

class AddAddressInitial extends AddAddressState {}

class LoadingAddAddressState extends AddAddressState {}

class SuccessAddAddressState extends AddAddressState {}

class ErrorAddAddressState extends AddAddressState {
  final String message;

  const ErrorAddAddressState({required this.message});

  @override
  List<Object> get props => [message];
}
