part of 'get_exchanges_bloc.dart';

abstract class GetExchangesState extends Equatable {
  const GetExchangesState();

  @override
  List<Object> get props => [];
}

class GetExchangesInitial extends GetExchangesState {}

class LoadingExchangesState extends GetExchangesState {}

class LoadedExchangesState extends GetExchangesState {
  final List<Exchange> exchanges;
  const LoadedExchangesState({required this.exchanges});

  @override
  List<Object> get props => [exchanges];
}

class ErrorExchangesState extends GetExchangesState {
  final String message;
  const ErrorExchangesState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
