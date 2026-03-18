import 'package:purity/core/entities_models/user/user.dart';
import 'package:purity/core/entities_models/user/user_address.dart';
import 'package:purity/core/helper/extensions/double_precision.dart';
import 'dart:convert';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.cRoll,
    required super.phone,
    // required super.email,
    // required super.password,
    // super.image,
    super.address,
    required super.oilQuantity,
    required super.exchangesNum,
    required super.money,
    // super.verify,
    // required super.active,
    required super.inviteNum,
    required super.pointsNum,
    required super.inviteCode,
    required super.createdAt,
    // super.modifiedAt,
    // super.deletedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'phone': phone,
      // 'email': email,
      // 'password': password,
      // 'image': image,
      if (address != null) 'address': address!.map((v) => v.toJson()).toList(),
      'oil_quantity': oilQuantity,
      'exchanges_num': exchangesNum,
      'money': money,
      'c_roll': cRoll,
      // 'verify': verify,
      // 'active': active,
      'invite_num': inviteNum,
      'points_num': pointsNum,
      'invite_code': inviteCode,
      'createdAt': createdAt,
      // 'modifiedAt': modifiedAt,
      // 'deletedAt': deletedAt,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    List<UserAddress> addresses = [];
    if (json['address'] != null) {
      var addressData = json['address'];
      if (addressData is String) {
        try {
          addressData = jsonDecode(addressData);
        } catch (e) {
          addressData = [];
        }
      }
      if (addressData is List) {
        addressData.forEach((v) {
          addresses.add(UserAddress.fromJson(v));
        });
      } else if (addressData is Map<String, dynamic>) {
        addresses.add(UserAddress.fromJson(addressData));
      }
    }
    return UserModel(
      cRoll: int.parse(json['c_roll'].toString()),
      id: int.parse(json['id'].toString()),
      name: json['name'],
      phone: json['phone'],
      // email: json['email'],
      // password: json['password'],
      // image: json['image'],
      address: addresses,
      oilQuantity: int.parse(json['oil_quantity'].toString()),
      exchangesNum: int.parse(json['exchanges_num'].toString()),
      money: double.parse(json['money'].toString()).toPrecision(1),
      // verify: json['verify'],
      // active: int.parse(json['active'].toString()),
      inviteNum: int.parse(json['invite_num'].toString()),
      pointsNum: int.parse(json['points_num'].toString()),
      inviteCode: json['invite_code'],
      createdAt: json['created_at'],
      // modifiedAt: json['modified_at'],
      // deletedAt: json['deleted_at'],
    );
  }
}
