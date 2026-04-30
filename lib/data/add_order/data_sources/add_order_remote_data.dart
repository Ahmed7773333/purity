import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class AddOrderRemoteData {
  Future<int> addOrder(
      int userId,
      String address,
      String city,
      String location,
      String arriveTime,
      String? phone,
      int oil,
      double earn,
      double shippingPrice,
      String zoneId,
      String areaId,
      double requiredUserMoney);
}

class AddOrderRemoteDataImpl extends AddOrderRemoteData {
  final http.Client client;

  AddOrderRemoteDataImpl({
    required this.client,
  });

  @override
  Future<int> addOrder(
      int userId,
      String address,
      String city,
      String location,
      String arriveTime,
      String? phone,
      int oil,
      double earn,
      double shippingPrice,
      String zoneId,
      String areaId,
      double requiredUserMoney) async {
    var body = json.encode({
      "user_id": userId,
      "address": address,
      "city": city,
      "location": location,
      "arrive_time": arriveTime,
      "phone": phone,
      "zone_id": zoneId,
      "area_id": areaId,
      "oil": oil,
      "type": "mobile",
      "earn": earn,
      "shipping_price": shippingPrice,
      "required_user_money": requiredUserMoney,
    });

    log('Adding Order Request: $body');

    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.addOrderEndPoint),
      body: body,
      headers: {
        'Content-Type': 'application/json',
      },
    );

    log('Adding Order Response: ${response.body}');

    if (response.statusCode == 200) {
      if (response.body.trim().startsWith('{')) {
        var orderNum = json.decode(response.body)["order_num"];
        if (orderNum != null) {
          // return int.parse(orderNum.toString().substring(3)) + 2;
          return int.parse(orderNum.toString());
        } else {
          throw ServerException();
        }
      } else {
        // Handle non-JSON response (likely an error message)
        throw ServerException(message: response.body);
      }
    } else {
      throw ServerException();
    }
  }
}
