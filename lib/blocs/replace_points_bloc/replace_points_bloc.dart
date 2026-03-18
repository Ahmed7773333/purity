import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/replace_points/use_cases/replace_points.dart';

part 'replace_points_event.dart';
part 'replace_points_state.dart';

class ReplacePointsBloc extends Bloc<ReplacePointsEvent, ReplacePointsState> {
  final ReplacePointsUseCase replacePointsUseCase;
  ReplacePointsBloc({
    required this.replacePointsUseCase,
  }) : super(ReplacePointsInitial()) {
    on<ReplacePointsEvent>((event, emit) async {
      if (event is ReplaceAllPointsEvent) {
        emit(ReplacingPointsState());
        final replacePoints =
            await replacePointsUseCase(event.userId, event.type, event.value);
        await replacePoints.fold(
          (failure) {
            emit(ErrorReplacePointsState(message: failureToMessage(failure)));
          },
          (success) async {
            emit(ReplacedpointsState(success: success));
          },
        );
      } else if (event is FinshWheelRotationEvent) {
        emit(FinshWheelRotationState());
      }
    });
  }
}
