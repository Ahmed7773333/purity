import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/category/category_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

import 'package:purity/core/local_data/local_data.dart';

abstract class GetCategoriesRemoteData {
  Future<List<CategoryModel>> getCategories();
}

class GetCategoriesRemoteDataImpl extends GetCategoriesRemoteData {
  final http.Client client;

  GetCategoriesRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<CategoryModel>> getCategories() async {
    String token = LocalData.data.getUserToken;
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json;charset=UTF-8',
      'Charset': 'utf-8'
    };
    var uri = Uri.https(AppStrings.baseUrl, AppStrings.getCategoriesEndPoint);
    log("Request URL: $uri");
    log("Request Headers: $headers");

    var response = await client.post(
      uri,
      headers: headers,
    );

    log("Response Status Code: ${response.statusCode}");
    log("Response Body: ${response.body}");
    if (response.statusCode == 200) {
      final dynamic decodedBody = json.decode(response.body);
      final List decodeJson = (decodedBody["data"] as List?) ?? [];
      final List<CategoryModel> categoryModels = decodeJson
          .map<CategoryModel>((json) => CategoryModel.fromJson(json))
          .toList();

      return categoryModels;
    } else {
      throw ServerException();
    }
  }
}
