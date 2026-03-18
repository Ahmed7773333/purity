import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:purity/data/add_address/repositories/add_address_repository.dart';

part 'add_address_event.dart';
part 'add_address_state.dart';

class AddAddressBloc extends Bloc<AddAddressEvent, AddAddressState> {
  final AddAddressRepository repository;

  AddAddressBloc({required this.repository}) : super(AddAddressInitial()) {
    on<AddNewAddressEvent>((event, emit) async {
      emit(LoadingAddAddressState());
      final result =
          await repository.addAddress(event.userId, event.addressJson);
      result.fold(
        (failure) =>
            emit(const ErrorAddAddressState(message: 'Failed to add address')),
        (success) => emit(SuccessAddAddressState()),
      );
    });
  }
}
