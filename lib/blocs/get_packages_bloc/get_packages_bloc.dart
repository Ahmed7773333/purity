import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/package/package.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_packages/use_cases/get_packages.dart';

part 'get_packages_event.dart';
part 'get_packages_state.dart';

class GetPackagesBloc extends Bloc<GetPackagesEvent, GetPackagesState> {
  final GetPackagesUseCase getPackagesUseCase;
  GetPackagesBloc({
    required this.getPackagesUseCase,
  }) : super(GetPackagesInitial()) {
    on<GetPackagesEvent>((event, emit) async {
      if (event is GetAllPackagesEvent) {
        emit(LoadingGetPackagesState());
        final getPackages = await getPackagesUseCase.call();
        getPackages.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorPackagesState(message: failure.message));
            } else {
              emit(ErrorPackagesState(message: failureToMessage(failure)));
            }
          },
          (packages) {
            emit(LoadedGetPackagesState(packages: packages));
          },
        );
      }
    });
  }
}
