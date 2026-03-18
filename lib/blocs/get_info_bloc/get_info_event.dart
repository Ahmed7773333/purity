part of 'get_info_bloc.dart';

abstract class GetInfoEvent extends Equatable {
  const GetInfoEvent();

  @override
  List<Object> get props => [];
}

class GetInfoDataEvent extends GetInfoEvent {}
