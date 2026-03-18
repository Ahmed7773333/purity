part of 'add_order_bloc.dart';

abstract class AddOrderEvent extends Equatable {
  const AddOrderEvent();

  @override
  List<Object> get props => [];
}

class MakeOrderEvent extends AddOrderEvent {
  final int userId;
  final String address;
  final String city;
  final String location;
  final String arriveTime;
  final String? phone;
  final int oil;
  final double earn;
  final double shippingPrice;
  final String zoneId;
  final String areaId;
  final double requiredUserMoney;
  const MakeOrderEvent({
    required this.userId,
    required this.address,
    required this.city,
    required this.location,
    required this.arriveTime,
    required this.oil,
    required this.earn,
    required this.shippingPrice,
    required this.zoneId,
    required this.areaId,
    required this.requiredUserMoney,
    this.phone,
  });
  @override
  List<Object> get props => [
        userId,
        address,
        city,
        location,
        arriveTime,
        oil,
        earn,
        shippingPrice,
        zoneId,
        areaId,
        requiredUserMoney,
      ];
}
