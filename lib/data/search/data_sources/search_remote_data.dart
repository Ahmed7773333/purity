import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class SearchRemoteData {
  Future<List<ProductModel>> search(String keywords);
}

class SearchRemoteDataImpl extends SearchRemoteData {
  final http.Client client;

  SearchRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<ProductModel>> search(String keywords) async {
    var response = await client.post(
        Uri.https(AppStrings.baseUrl, AppStrings.searchEndPoint),
        body: json.encode({"keywords": keywords}));
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["data"] as List;
      final List<ProductModel> productModels = decodeJson
          .map<ProductModel>((json) => ProductModel.fromJson(json))
          .toList();
      return productModels;
    } else if (response.body.contains('No products found.')) {
      return [];
    } else {
      throw ServerException();
    }
  }
}
