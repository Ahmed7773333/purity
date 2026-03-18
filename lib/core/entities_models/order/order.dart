import 'package:equatable/equatable.dart';

class Orders extends Equatable {
  final int? id;
  final int orderNum;
  final int userId;
  final int oilQuantity;
  // final double price;
  final String status;
  final String? phone;
  final String city;
  final String address;
  final String location;
  final String arriveTime;
  final int done;
  final String createdAt;

  const Orders({
    this.id,
    required this.orderNum,
    required this.userId,
    required this.oilQuantity,
    // required this.price,
    required this.status,
    this.phone,
    required this.city,
    required this.address,
    required this.location,
    required this.arriveTime,
    required this.done,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        oilQuantity,
        // price,
        status,
        city,
        location,
        address,
        arriveTime,
        done,
        createdAt
      ];
}
