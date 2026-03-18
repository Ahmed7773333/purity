import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class AddProductToCartRemoteData {
  Future<bool> addProductToCart(
    int userId,
    int productId,
    int productNum,
  );
}

class AddProductToCartRemoteDataImpl extends AddProductToCartRemoteData {
  final http.Client client;

  AddProductToCartRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> addProductToCart(
      int userId, int productId, int productNum) async {
    var body = {
      "user_id": userId,
      "product_id": productId,
      "product_num": productNum
    };
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.addProductToCartEndPoint),
      body: json.encode(body),
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      throw ServerException();
    }
  }
}
