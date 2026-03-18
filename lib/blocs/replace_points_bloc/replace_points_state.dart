part of 'replace_points_bloc.dart';

abstract class ReplacePointsState extends Equatable {
  const ReplacePointsState();

  @override
  List<Object> get props => [];
}

class ReplacePointsInitial extends ReplacePointsState {}

class ReplacingPointsState extends ReplacePointsState {}
class FinshWheelRotationState extends ReplacePointsState {}

class ReplacedpointsState extends ReplacePointsState {
  final bool success;
  const ReplacedpointsState({required this.success});

  @override
  List<Object> get props => [success];
}

class ErrorReplacePointsState extends ReplacePointsState {
  final String message;
  const ErrorReplacePointsState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
