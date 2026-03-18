part of 'get_contacts_bloc.dart';

abstract class GetContactsState extends Equatable {
  const GetContactsState();
  
  @override
  List<Object> get props => [];
}

class GetContactsInitial extends GetContactsState {}
class LoadingContactsState extends GetContactsState {}

class LoadedContactsState extends GetContactsState {
  final List<Contact> contacts;
  const LoadedContactsState({required this.contacts});

  @override
  List<Object> get props => [contacts];
}

class ErrorContactsState extends GetContactsState {
  final String message;
  const ErrorContactsState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
