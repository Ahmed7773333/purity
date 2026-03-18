part of 'add_address_bloc.dart';

abstract class AddAddressEvent extends Equatable {
  const AddAddressEvent();

  @override
  List<Object> get props => [];
}

class AddNewAddressEvent extends AddAddressEvent {
  final int userId;
  final String addressJson;

  const AddNewAddressEvent({required this.userId, required this.addressJson});

  @override
  List<Object> get props => [userId, addressJson];
}
