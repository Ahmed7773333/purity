import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/order/order.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_orders/use_cases/get_orders.dart';

part 'get_orders_event.dart';
part 'get_orders_state.dart';

class GetOrdersBloc extends Bloc<GetOrdersEvent, GetOrdersState> {
  final GetOrdersUseCase getOrdersUseCase;
  GetOrdersBloc({required this.getOrdersUseCase}) : super(GetOrdersInitial()) {
    on<GetOrdersEvent>((event, emit) async {
      if (event is GetAllOrdersEvent) {
        await getOrders(getOrdersUseCase, event.userId, emit);
      }
    });
  }
}

Future getOrders(
  GetOrdersUseCase getAllOrders,
  int userId,
  Emitter<GetOrdersState> emit,
) async {
  emit(LoadingOrdersState());
  final getOrders = await getAllOrders(userId);
  await getOrders.fold(
    (failure) async {
      emit(ErrorOrdersState(message: failureToMessage(failure)));
    },
    (orders) async {
      emit(LoadedOrdersState(orders: orders));
    },
  );
}
