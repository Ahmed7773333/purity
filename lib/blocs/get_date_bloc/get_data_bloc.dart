import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_data/use_cases/get_data.dart';

part 'get_data_event.dart';
part 'get_data_state.dart';

class GetDataBloc extends Bloc<GetDataEvent, GetDataState> {
  final GetDataUseCase getDataUseCase;
  GetDataBloc({required this.getDataUseCase}) : super(GetDataInitial()) {
    on<GetDataEvent>((event, emit) async {
      if (event is GetAllDataEvent) {
        emit(LoadingGetDataState());
        final allData = await getDataUseCase(event.token);
        allData.fold(
          (failure) {
            emit(ErrorGetDataState(message: failureToMessage(failure)));
          },
          (success) {
            emit(LoadedGetDataState(success: success));
          },
        );
      } else if (event is FirstStartAppEvent) {
        emit(FirstStartAppState());
      }
    });
  }
}
