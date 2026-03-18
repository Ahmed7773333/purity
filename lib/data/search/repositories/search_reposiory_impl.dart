import 'package:dartz/dartz.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/classes/network/network_info.dart';
import 'package:purity/data/search/data_sources/search_remote_data.dart';
import 'package:purity/domain/search/repositories/search_reposiory.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteData remoteDataSource;
  final NetworkInfo networkInfo;

  SearchRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Product>>> search(String keywords) async {
    if (await networkInfo.isNetworkConnected) {
      try {
        final List<ProductModel> products = await remoteDataSource.search(keywords);
        return Right(products);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}
