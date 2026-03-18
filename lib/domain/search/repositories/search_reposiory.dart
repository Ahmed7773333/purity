import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<Product>>> search(String keywords);
}
