import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/packages_cart/packages_cart_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetCartPackagesRemoteData {
  Future<List<PackagesCartModel>> getCartPackages(int userId);
}

class GetCartPackagesRemoteDataImpl extends GetCartPackagesRemoteData {
  final http.Client client;

  GetCartPackagesRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<PackagesCartModel>> getCartPackages(int userId) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getCartProductsEndPoint),
      body: json.encode({"user_id": userId}),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["offers"] as List;
      final List<PackagesCartModel> cartProductModels = decodeJson
          .map<PackagesCartModel>((json) => PackagesCartModel.fromJson(json))
          .toList();
      return cartProductModels;
    } else if (response.body.contains('No Items found In Cart')) {
      return [];
    } else {
      throw ServerException();
    }
  }
}
