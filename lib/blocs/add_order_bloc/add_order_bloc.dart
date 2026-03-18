import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/add_order/use_cases/add_order.dart';

part 'add_order_event.dart';
part 'add_order_state.dart';

class AddOrderBloc extends Bloc<AddOrderEvent, AddOrderState> {
  final AddOrderUseCase orderUseCase;
  AddOrderBloc({required this.orderUseCase}) : super(AddOrderInitial()) {
    on<AddOrderEvent>((event, emit) async {
      if (event is MakeOrderEvent) {
        emit(LoadingAddOrderState());
        final orderNum = await orderUseCase(
          event.userId,
          event.address,
          event.city,
          event.location,
          event.arriveTime,
          event.phone,
          event.oil,
          event.earn,
          event.shippingPrice,
          event.zoneId,
          event.areaId,
          event.requiredUserMoney,
        );
        orderNum.fold(
          (failure) {
            emit(ErrorAddOrderState(message: failureToMessage(failure)));
          },
          (orderNum) {
            emit(LoadedAddOrderState(orderNum: orderNum));
          },
        );
      }
    });
  }
}
