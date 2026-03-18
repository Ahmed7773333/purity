import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/exchange/add_exchange_request.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';

abstract class AddExchangeRemoteData {
  Future<bool> addExchange(AddExchangeRequest exchange);
}

class AddExchangeRemoteDataImpl extends AddExchangeRemoteData {
  final http.Client client;

  AddExchangeRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> addExchange(AddExchangeRequest exchange) async {
    var body = exchange.toJson();
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.addExchangeEndPoint),
      body: json.encode(body),
    );
    log("AddExchange Request Endpoint: ${Uri.https(AppStrings.baseUrl, AppStrings.addExchangeEndPoint)}");
    log("AddExchange Request Body: ${json.encode(body)}");
    log("AddExchange Response Status Code: ${response.statusCode}");
    log("AddExchange Response Body: ${response.body}");
    if (response.statusCode == 200) {
      final responseBody = json.decode(response.body) as Map;
      final bool success = responseBody["success"] == 1;
      String? user = json.encode(responseBody['user']);
      if (success) {
        LocalData.data.cacheUser(user);
      }
      // User user = LocalData.data.getUser;
      // final UserModel newUser = UserModel(
      //   id: user.id,
      //   name: user.name,
      //   phone: user.phone,
      //   oilQuantity: responseBody["total_quantity"],
      //   exchangesNum: responseBody["exchanges_num"],
      //   money: double.parse(json.encode(responseBody["total_price"])),
      //   inviteNum: user.inviteNum,
      //   pointsNum: user.pointsNum,
      //   inviteCode: user.inviteCode,
      //   createdAt: user.createdAt,
      // );
      // LocalData.data.cacheUser(json.encode(newUser.toJson()));
      return success;
    } else {
      log('AddExchange Error: ${response.statusCode}');
      log('AddExchange Body: ${response.body}');
      throw ErrorFailure(message: 'لم يتم عمل تبديل');
    }
  }
}
