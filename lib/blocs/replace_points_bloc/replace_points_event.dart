part of 'replace_points_bloc.dart';

abstract class ReplacePointsEvent extends Equatable {
  const ReplacePointsEvent();

  @override
  List<Object> get props => [];
}

class ReplaceAllPointsEvent extends ReplacePointsEvent {
  final int userId;
  final String type;
  final double value;
  const ReplaceAllPointsEvent({
    required this.userId,
    required this.type,
    required this.value,
  });

  @override
  List<Object> get props => [userId];
}

class FinshWheelRotationEvent extends ReplacePointsEvent {
  const FinshWheelRotationEvent();
  @override
  List<Object> get props => [];
}
