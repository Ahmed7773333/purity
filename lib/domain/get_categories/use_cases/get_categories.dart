import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/get_categories/repositories/get_categories_repository.dart';

class GetCategoriesUseCase {
  final GetCategoriesRepository repository;

  GetCategoriesUseCase({required this.repository});

  Future<Either<Failure, List<Category>>> call() async {
    return await repository.getCategories();
  }
}
