part of 'get_contacts_bloc.dart';

abstract class GetContactsEvent extends Equatable {
  const GetContactsEvent();

  @override
  List<Object> get props => [];
}

class GetAllContactsEvent extends GetContactsEvent {}
