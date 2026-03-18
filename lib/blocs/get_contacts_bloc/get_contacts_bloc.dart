import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/contact/contact.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_contacts/use_cases/get_contacts.dart';

part 'get_contacts_event.dart';
part 'get_contacts_state.dart';

class GetContactsBloc extends Bloc<GetContactsEvent, GetContactsState> {
  final GetContactsUseCase getContactsUseCase;
  GetContactsBloc({required this.getContactsUseCase})
      : super(GetContactsInitial()) {
    on<GetContactsEvent>((event, emit) async {
      if (event is GetAllContactsEvent) {
        await getContacts(getContactsUseCase, emit);
      }
    });
  }
}

Future getContacts(
  GetContactsUseCase getAllContacts,
  Emitter<GetContactsState> emit,
) async {
  emit(LoadingContactsState());
  final getContacts = await getAllContacts();
  await getContacts.fold(
    (failure) async {
      emit(ErrorContactsState(message: failureToMessage(failure)));
    },
    (contacts) async {
      emit(LoadedContactsState(contacts: contacts));
    },
  );
}
