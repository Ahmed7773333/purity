import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_exchanges/use_cases/get_exchanges.dart';
part 'get_exchanges_event.dart';
part 'get_exchanges_state.dart';

class GetExchangesBloc extends Bloc<GetExchangesEvent, GetExchangesState> {
  final GetExchangesUseCase getAllExchanges;
  GetExchangesBloc({
    required this.getAllExchanges,
  }) : super(GetExchangesInitial()) {
    on<GetExchangesEvent>((event, emit) async {
      if (event is GetAllExchangesEvent) {
        await getExchanges(getAllExchanges, event.userId, emit);
      }
    });
  }
}

Future getExchanges(
  GetExchangesUseCase getAllExchanges,
  int userId,
  Emitter<GetExchangesState> emit,
) async {
  emit(LoadingExchangesState());
  final getExchanges = await getAllExchanges(userId);
  await getExchanges.fold(
    (failure) async {
      emit(ErrorExchangesState(message: failureToMessage(failure)));
    },
    (exchanges) async {
      emit(LoadedExchangesState(exchanges: exchanges));
    },
  );
}
