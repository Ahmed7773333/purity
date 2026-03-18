part of 'search_bloc.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}


class CreateSearchEvent extends SearchEvent {
  final String keywords;

  const CreateSearchEvent({required this.keywords});
}
