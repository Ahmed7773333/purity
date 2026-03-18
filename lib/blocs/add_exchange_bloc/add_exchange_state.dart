part of 'add_exchange_bloc.dart';

abstract class AddExchangeState extends Equatable {
  const AddExchangeState();

  @override
  List<Object> get props => [];
}

class AddExchangeInitial extends AddExchangeState {}

class LoadingAddExchangeState extends AddExchangeState {}

class LoadingPackagesState extends AddExchangeState {}

class OilQuaState extends AddExchangeState {}

class AddedExchangeState extends AddExchangeState {
  final Exchange exchange;

  const AddedExchangeState({
    required this.exchange,
  });

  @override
  List<Object> get props => [exchange];
}

class LoadedPackagesState extends AddExchangeState {
  final List<OilPackage> package;

  const LoadedPackagesState({
    required this.package,
  });

  @override
  List<Object> get props => [package];
}

class FailedAddExchangeState extends AddExchangeState {}

class ErrorAddExchangeState extends AddExchangeState {
  final String message;

  const ErrorAddExchangeState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class ErrorGetPackagesState extends AddExchangeState {
  final String message;

  const ErrorGetPackagesState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
