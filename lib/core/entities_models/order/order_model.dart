import 'package:purity/core/entities_models/order/order.dart';

class OrderModel extends Orders {
  const OrderModel({
    super.id,
    required super.orderNum,
    required super.userId,
    required super.oilQuantity,
    // required super.price,
    required super.status,
    required super.phone,
    required super.city,
    required super.address,
    required super.location,
    required super.arriveTime,
    required super.done,
    required super.createdAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'order_num': orderNum,
      'userId': userId,
      'oil_quantity': oilQuantity,
      // 'price': price,
      'status': status,
      'phone': phone,
      'city': city,
      'address': address,
      'location': location,
      'arriveTime': arriveTime,
      'done': done,
      'createdAt': createdAt,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: int.parse(json['id'].toString()),
      orderNum: int.parse(json['order_num'].toString()),
      userId: int.parse(json['user_id'].toString()),
      oilQuantity: int.parse(json['oil_quantity'].toString()),
      // price: double.parse(json['price'].toString()),
      status: json['status'].toString(),
      phone: json['phone'].toString(),
      city: json['city'].toString(),
      address: json['address'].toString(),
      location: json['location'].toString(),
      arriveTime: json['arrive_time'].toString(),
      done: int.parse(json['done'].toString()),
      createdAt: json['created_at'].toString(),
    );
  }
}
