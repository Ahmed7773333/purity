import 'package:purity/core/entities_models/package/package_model.dart';
import 'package:purity/core/entities_models/packages_cart/packages_cart.dart';

class PackagesCartModel extends PackagesCart {
  const PackagesCartModel({
    required super.id,
    required super.userId,
    required super.packageId,
    required super.packageNum,
    required super.package,
    
    required super.createdAt,
    super.modifiedAt,
    super.deletedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'offer_id': packageId,
      'offer_num': packageNum,
      'createdAt': createdAt,
      'modifiedAt': modifiedAt,
      'deletedAt': deletedAt,
    };
  }

  factory PackagesCartModel.fromJson(Map<String, dynamic> json) {
    return PackagesCartModel(
      id: int.parse(json['id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      packageId: int.parse(json['offer_id'].toString()),
      packageNum: int.parse(json['offer_num'].toString()),
      package: PackageModel.fromJson(json['offer']),
      createdAt: json['created_at'],
      modifiedAt: json['modified_at'],
      deletedAt: json['deleted_at'],
    );
  }
}
