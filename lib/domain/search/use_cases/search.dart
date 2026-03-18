import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/domain/search/repositories/search_reposiory.dart';

class SearchUseCase {
  final SearchRepository repository;
  SearchUseCase({
    required this.repository,
  });

  Future<Either<Failure, List<Product>>> call(String keywords) async {
    return await repository.search(keywords);
  }
}
