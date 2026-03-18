import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/user/user_address.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String phone;
  // final String email;
  // final String password;
  // final String? image;
  final List<UserAddress>? address;
  final int oilQuantity;
  final int exchangesNum;
  final double money;
  // final String? verify;
  // final int active;
  final int inviteNum;
  final int cRoll;
  final int pointsNum;
  final String inviteCode;
  final String createdAt;
  // final String? modifiedAt;
  // final String? deletedAt;
  int get realQuantitiy =>
      oilQuantity > 1010 ? oilQuantity - 1010 : oilQuantity;
  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.cRoll,
    // required this.email,
    // required this.password,
    // this.image,
    this.address,
    required this.oilQuantity,
    required this.exchangesNum,
    required this.money,
    // this.verify,
    // required this.active,
    required this.inviteNum,
    required this.pointsNum,
    required this.inviteCode,
    required this.createdAt,
    // this.modifiedAt,
    // this.deletedAt,
  });

  @override
  List<Object?> get props => [
        id,
        phone,
        name,
        money,
        oilQuantity,
        exchangesNum,
        inviteNum,
        pointsNum,
        inviteCode,
        createdAt,
        cRoll,
        address,
      ];
}
