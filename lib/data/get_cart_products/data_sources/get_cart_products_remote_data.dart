import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/cart/cart_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetCartProductsRemoteData {
  Future<List<CartModel>> getCartProducts(int userId);
}

class GetCartProductsRemoteDataImpl extends GetCartProductsRemoteData {
  final http.Client client;

  GetCartProductsRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<CartModel>> getCartProducts(int userId) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getCartProductsEndPoint),
      body: json.encode({"user_id": userId}),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["products"] as List;
      final List<CartModel> cartProductModels = decodeJson
          .map<CartModel>((json) => CartModel.fromJson(json))
          .toList();
      return cartProductModels;
    } else if (response.body.contains('No Items found In Cart')) {
      return [];
    } else {
      throw ServerException();
    }
  }
}
