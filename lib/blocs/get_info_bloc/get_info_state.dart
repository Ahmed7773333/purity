part of 'get_info_bloc.dart';

abstract class GetInfoState extends Equatable {
  const GetInfoState();

  @override
  List<Object> get props => [];
}

class GetInfoInitial extends GetInfoState {}

class LoadingInfoState extends GetInfoState {}

class LoadedInfoState extends GetInfoState {
  final InfoResponse infoResponse;

  const LoadedInfoState({required this.infoResponse});

  @override
  List<Object> get props => [infoResponse];
}

class ErrorInfoState extends GetInfoState {
  final String message;

  const ErrorInfoState({required this.message});

  @override
  List<Object> get props => [message];
}
