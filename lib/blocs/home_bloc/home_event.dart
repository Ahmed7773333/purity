part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class GetEvent extends HomeEvent {}

class SelectCategoryEvent extends HomeEvent {
  final int selectedCategory;
  final LoadedState state;

  const SelectCategoryEvent({
    required this.selectedCategory,
    required this.state,
  });
}
