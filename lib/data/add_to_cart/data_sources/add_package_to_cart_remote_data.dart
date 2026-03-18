import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class AddPackageToCartRemoteData {
  Future<bool> addPackageToCart(int userId, int packageId, int packageNum);
}

class AddPackageToCartRemoteDataImpl extends AddPackageToCartRemoteData {
  final http.Client client;

  AddPackageToCartRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> addPackageToCart(
      int userId, int packageId, int packageNum) async {
    var body = {
      "user_id": userId,
      "offer_id": packageId,
      "offer_num": packageNum
    };
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.addPackageToCartEndPoint),
      body: json.encode(body),
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      throw ServerException();
    }
  }
}
