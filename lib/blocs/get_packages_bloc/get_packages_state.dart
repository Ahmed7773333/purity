part of 'get_packages_bloc.dart';

abstract class GetPackagesState extends Equatable {
  const GetPackagesState();

  @override
  List<Object> get props => [];
}

class GetPackagesInitial extends GetPackagesState {}

class LoadedGetPackagesState extends GetPackagesState {
  final List<Package> packages;
  const LoadedGetPackagesState({
    required this.packages,
  });
}

class LoadingGetPackagesState extends GetPackagesState {}

class ErrorPackagesState extends GetPackagesState {
  final String message;
  const ErrorPackagesState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
