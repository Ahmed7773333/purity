import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_orders/use_cases/get_order_details.dart';

part 'get_order_details_event.dart';
part 'get_order_details_state.dart';

class GetOrderDetailsBloc
    extends Bloc<GetOrderDetailsEvent, GetOrderDetailsState> {
  final GetOrderDetailsUseCase getOrderDetailsUseCase;

  GetOrderDetailsBloc({required this.getOrderDetailsUseCase})
      : super(GetOrderDetailsInitial()) {
    on<GetOrderDetailsEventStart>((event, emit) async {
      emit(GetOrderDetailsLoading());
      final result = await getOrderDetailsUseCase(event.orderId);
      result.fold(
        (failure) =>
            emit(GetOrderDetailsError(message: failureToMessage(failure))),
        (orderDetails) =>
            emit(GetOrderDetailsLoaded(orderDetails: orderDetails)),
      );
    });
  }
}
