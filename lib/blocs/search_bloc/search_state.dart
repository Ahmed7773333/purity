part of 'search_bloc.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoaded extends SearchState {
  final List<Product> products;
  final String keywords;
  const SearchLoaded( {
    required this.products,
    required this.keywords,
  });
}

class SearchLoading extends SearchState {}

class ErrorSearchState extends SearchState {
  final String message;
  const ErrorSearchState({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}
