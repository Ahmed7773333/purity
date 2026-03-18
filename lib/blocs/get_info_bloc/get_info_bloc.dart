import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/info/info_model.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_info/use_cases/get_info.dart';

part 'get_info_event.dart';
part 'get_info_state.dart';

class GetInfoBloc extends Bloc<GetInfoEvent, GetInfoState> {
  final GetInfoUseCase getInfoUseCase;

  GetInfoBloc({required this.getInfoUseCase}) : super(GetInfoInitial()) {
    on<GetInfoEvent>((event, emit) async {
      if (event is GetInfoDataEvent) {
        emit(LoadingInfoState());
        final result = await getInfoUseCase();
        result.fold(
          (failure) => emit(ErrorInfoState(message: failureToMessage(failure))),
          (info) => emit(LoadedInfoState(infoResponse: info)),
        );
      }
    });
  }
}
