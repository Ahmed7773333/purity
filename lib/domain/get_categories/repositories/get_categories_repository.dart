import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';

abstract class GetCategoriesRepository {
  Future<Either<Failure, List<Category>>> getCategories();
}
