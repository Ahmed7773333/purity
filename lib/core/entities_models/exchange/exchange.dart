import 'package:equatable/equatable.dart';

class Exchange extends Equatable {
  final int? id;
  final int userId;
  final int quantity;
  final double price;
  // final String name;
  // final String phone;
  // final String city;
  // final String address;
  // final String location;
  // final String arriveTime;
  final int? done;
  const Exchange({
    this.id,
    required this.userId,
    required this.quantity,
    required this.price,
    // required this.name,
    // required this.phone,
    // required this.city,
    // required this.address,
    // required this.location,
    // required this.arriveTime,
    this.done,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        quantity,
        price,
        // name,
        // phone,
        // city,
        // location,
        // address,
        // arriveTime,
        done
      ];
}
