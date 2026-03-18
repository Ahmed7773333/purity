import 'package:equatable/equatable.dart';
import 'package:purity/core/entities_models/package/package.dart';

class PackagesCart extends Equatable {
  final int id;
  final int userId;
  final int packageId;
  final int packageNum;
  final Package package;
  
  final String createdAt;
  final String? modifiedAt;
  final String? deletedAt;

  const PackagesCart({
    required this.id,
    required this.userId,
    required this.packageId,
    required this.packageNum,
    required this.package,
    
    required this.createdAt,
    this.modifiedAt,
    this.deletedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        packageId,
        packageNum,
        package,
        createdAt,
        modifiedAt,
        deletedAt,
      ];
}
