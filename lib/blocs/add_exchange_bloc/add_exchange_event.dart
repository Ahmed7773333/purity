part of 'add_exchange_bloc.dart';

abstract class AddExchangeEvent extends Equatable {
  const AddExchangeEvent();

  @override
  List<Object> get props => [];
}

class CreateExchangeEvent extends AddExchangeEvent {
  final AddExchangeRequest exchange;
  const CreateExchangeEvent({required this.exchange});

  @override
  List<Object> get props => [exchange];
}

class GetOilPackages extends AddExchangeEvent {
  const GetOilPackages();

  @override
  List<Object> get props => [];
}

class OilQua extends AddExchangeEvent {
  const OilQua();

  @override
  List<Object> get props => [];
}
