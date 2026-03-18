import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/exchange/exchange.dart';
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/add_exchange/use_cases/add_exchange.dart';
import 'package:purity/domain/get_packages/use_cases/get_packages.dart';

import '../../core/entities_models/oil_package/package_model.dart';

part 'add_exchange_event.dart';

part 'add_exchange_state.dart';

class AddExchangeBloc extends Bloc<AddExchangeEvent, AddExchangeState> {
  final AddExchangeUseCase addExchangeUseCase;
  final GetPackagesUseCase getPackagesUseCase;

  AddExchangeBloc(
      {required this.addExchangeUseCase, required this.getPackagesUseCase})
      : super(AddExchangeInitial()) {
    on<AddExchangeEvent>((event, emit) async {
      if (event is CreateExchangeEvent) {
        emit(LoadingAddExchangeState());
        final exchanged = await addExchangeUseCase(event.exchange);
        exchanged.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorAddExchangeState(message: failure.message));
            } else {
              emit(ErrorAddExchangeState(message: failureToMessage(failure)));
            }
          },
          (isAdd) {
            if (isAdd) {
              final exchange = Exchange(
                userId: event.exchange.userId,
                quantity: event.exchange.quantity,
                price: event.exchange.price,
              );
              emit(AddedExchangeState(exchange: exchange));
            } else {
              emit(FailedAddExchangeState());
            }
          },
        );
      } else if (event is GetOilPackages) {
        emit(LoadingPackagesState());
        final exchanged = await getPackagesUseCase.oilPackages();
        exchanged.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorGetPackagesState(message: failure.message));
            } else {
              emit(ErrorGetPackagesState(message: failureToMessage(failure)));
            }
          },
          (package) {
            emit(LoadedPackagesState(package: package));
          },
        );
      }
    });
  }
}
