import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/search/use_cases/search.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchUseCase searchUseCase;
  SearchBloc({
    required this.searchUseCase,
  }) : super(SearchInitial()) {
    on<SearchEvent>((event, emit) async {
      // Search
      if (event is CreateSearchEvent) {
        emit(SearchLoading());
        final getProducts = await searchUseCase(event.keywords);
        getProducts.fold(
          (failure) {
            if (failure is ErrorFailure) {
              emit(ErrorSearchState(message: failure.message));
            } else {
              emit(ErrorSearchState(message: failureToMessage(failure)));
            }
          },
          (products) {
            emit(SearchLoaded(products: products, keywords: event.keywords));
          },
        );
      }
    });
  }
}
