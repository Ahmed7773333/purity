import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_products/use_cases/get_category_products.dart';

part 'get_category_products_event.dart';
part 'get_category_products_state.dart';

class GetCategoryProductsBloc
    extends Bloc<GetCategoryProductsEvent, GetCategoryProductsState> {
  final GetCategoryProductsUseCase getCategoryProductsUseCase;

  GetCategoryProductsBloc({required this.getCategoryProductsUseCase})
      : super(GetCategoryProductsInitial()) {
    on<GetCategoryProductsEvent>((event, emit) async {
      if (event is GetCategoryProductsDataEvent) {
        emit(LoadingCategoryProductsState());
        final result = await getCategoryProductsUseCase(
          categoryId: event.categoryId,
        );
        result.fold(
          (failure) => emit(
              ErrorCategoryProductsState(message: failureToMessage(failure))),
          (products) => emit(LoadedCategoryProductsState(products: products)),
        );
      }
    });
  }
}
