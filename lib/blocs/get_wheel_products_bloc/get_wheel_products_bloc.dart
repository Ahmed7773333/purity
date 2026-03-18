import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/entities_models/product/product_model.dart';
import '../../core/helper/classes/errors/failures.dart';
import '../../core/helper/functions/failure_to_message.dart';
import '../../domain/get_products/use_cases/get_products.dart';

part 'get_wheel_products_event.dart';

part 'get_wheel_products_state.dart';

class GetWheelProductsBloc
    extends Bloc<WheelProductsEvent, GetWheelProductsState> {
  final GetProductsUseCase getProductsUseCase;


  List<ProductModel>? wheelProducts;
  GetWheelProductsBloc({required this.getProductsUseCase})
      : super(GetWheelProductsInitial()) {
    on<WheelProductsEvent>((event, emit) async {
      if (event is GetWheelProducts) {
        emit(LoadingWheelState());
        final getProducts = await getProductsUseCase.getWheelProducts();

        await getProducts.fold(
          (failure) async {
            if (failure is ErrorFailure) {
              emit(ErrorProductsState(message: failure.message));
            } else {
              emit(ErrorProductsState(message: failureToMessage(failure)));
            }
          },
          (products) async {
            wheelProducts=products;
            debugPrint(products.toString());
            emit(LoadedWheelState(products: products));
          },
        );
      }
    });
  }
}
