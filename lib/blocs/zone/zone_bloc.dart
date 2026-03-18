import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/zone/zone_model.dart';
import 'package:purity/data/zone/repositories/zone_repository.dart';

part 'zone_event.dart';
part 'zone_state.dart';

class ZoneBloc extends Bloc<ZoneEvent, ZoneState> {
  final ZoneRepository repository;

  ZoneBloc({required this.repository}) : super(ZoneInitial()) {
    on<GetAllZonesEvent>((event, emit) async {
      emit(LoadingZonesState());
      final result = await repository.getAllZones();
      result.fold(
        (failure) => emit(const ErrorZonesState(message: 'Failed to load zones')),
        (zones) => emit(LoadedZonesState(zones: zones)),
      );
    });
  }
}
