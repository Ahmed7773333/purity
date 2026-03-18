// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'get_data_bloc.dart';

abstract class GetDataState extends Equatable {
  const GetDataState();

  @override
  List<Object> get props => [];
}

class GetDataInitial extends GetDataState {}

class LoadingGetDataState extends GetDataState {}

class FirstStartAppState extends GetDataState {}

class LoadedGetDataState extends GetDataState {
  final bool success;
  const LoadedGetDataState({
    required this.success,
  });
}

class ErrorGetDataState extends GetDataState {
  final String message;
  const ErrorGetDataState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
