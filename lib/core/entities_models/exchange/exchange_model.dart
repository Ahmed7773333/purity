import 'package:purity/core/entities_models/exchange/exchange.dart';

class ExchangeModel extends Exchange {
  const ExchangeModel({
    super.id,
    required super.userId,
    required super.quantity,
    required super.price,
    // required super.name,
    // required super.phone,
    // required super.city,
    // required super.address,
    // required super.location,
    // required super.arriveTime,
    super.done,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      // 'id': id,
      'userId': userId,
      'quantity': quantity,
      'price': price,

      // 'name': name,
      // 'phone': phone,
      // 'city': city,
      // 'address': address,
      // 'location': location,
      // 'arriveTime': arriveTime,
      'done': done,
    };
  }

  factory ExchangeModel.fromJson(Map<String, dynamic> json) {
    return ExchangeModel(
      id: int.parse(json['id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      quantity: int.parse(json['quantity'].toString()),
      price: double.parse(json['price'].toString()),
      // name: json['name'],
      // phone: json['phone'],
      // city: json['city'],
      // address: json['address'],
      // location: json['location'],
      // arriveTime: json['arrive_time'],
      done: int.parse(json['done'].toString()),
    );
  }
}
