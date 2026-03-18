part of 'zone_bloc.dart';

abstract class ZoneState extends Equatable {
  const ZoneState();

  @override
  List<Object> get props => [];
}

class ZoneInitial extends ZoneState {}

class LoadingZonesState extends ZoneState {}

class LoadedZonesState extends ZoneState {
  final List<ZoneModel> zones;

  const LoadedZonesState({required this.zones});

  @override
  List<Object> get props => [zones];
}

class ErrorZonesState extends ZoneState {
  final String message;

  const ErrorZonesState({required this.message});

  @override
  List<Object> get props => [message];
}
