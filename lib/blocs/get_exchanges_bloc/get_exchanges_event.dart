part of 'get_exchanges_bloc.dart';

abstract class GetExchangesEvent extends Equatable {
  const GetExchangesEvent();

  @override
  List<Object> get props => [];
}

// Get
class GetAllExchangesEvent extends GetExchangesEvent {
  final int userId;
  const GetAllExchangesEvent({
    required this.userId,
  });
  @override
  List<Object> get props => [userId];
}

