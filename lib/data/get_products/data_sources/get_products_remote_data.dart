import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/category/category_model.dart';
import 'package:purity/core/entities_models/product/product_model.dart';
import 'package:purity/core/entities_models/product/products_categories.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetProductsRemoteData {
  Future<ProductsCategories> getProducts();
  Future<List<ProductModel>> getWheelProducts();
  Future<List<ProductModel>> getFeatureProducts();
}

class GetProductsRemoteDataImpl extends GetProductsRemoteData {
  final http.Client client;

  GetProductsRemoteDataImpl({
    required this.client,
  });

  @override
  Future<ProductsCategories> getProducts() async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getProductsEndPoint),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["products"] as List;
      List<ProductModel> productModels = decodeJson
          .map<ProductModel>((json) => ProductModel.fromJson(json))
          .toList();
      final List decodeJson2 = json.decode(response.body)["categories"] as List;
      final List<CategoryModel> categorieModels = decodeJson2
          .map<CategoryModel>((json) => CategoryModel.fromJson(json))
          .toList();

      productModels =
          productModels.where((element) => element.qua > 0).toList();
      return ProductsCategories(
        products: productModels,
        categories: categorieModels,
      );
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<ProductModel>> getWheelProducts() async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getWheelProductsEndPoint),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["products"] as List;
      List<ProductModel> productModels = decodeJson
          .map<ProductModel>((json) => ProductModel.fromJson(json))
          .toList();

      return productModels;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<ProductModel>> getFeatureProducts() async {
    var response = await client.post(
      //TODO: the client asked for it to be all products
      Uri.https(AppStrings.baseUrl, AppStrings.getFeatureProductsEndPoint),
    );
    if (response.statusCode == 200) {
      final List decodeJson =
          (json.decode(response.body)["products"] as List?) ?? [];
      List<ProductModel> productModels = decodeJson
          .map<ProductModel>((json) => ProductModel.fromJson(json))
          .toList();
      log(((response.body)).toString());
      return productModels;
    } else {
      throw ServerException();
    }
  }
}
