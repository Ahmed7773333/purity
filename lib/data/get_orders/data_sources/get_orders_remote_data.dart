import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/order/order_model.dart';
import 'package:purity/core/entities_models/order/order_details_response.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetOrdersRemoteData {
  Future<List<OrderModel>> getOrders(int userId);
  Future<OrderDetailsResponse> getOrderDetails(int orderId);
}

class GetOrdersRemoteDataImpl extends GetOrdersRemoteData {
  final http.Client client;

  GetOrdersRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<OrderModel>> getOrders(int userId) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getAllOrdersEndPoint),
      body: json.encode({"user_id": userId}),
    );
    log(response.body);
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["data"] as List;
      final List<OrderModel> cartProductModels = decodeJson
          .map<OrderModel>((json) => OrderModel.fromJson(json))
          .toList();
      return cartProductModels;
    } else if (response.body.contains('No Orders found')) {
      return [];
    } else {
      throw ServerException();
    }
  }

  @override
  Future<OrderDetailsResponse> getOrderDetails(int orderId) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getOrderDetailsEndPoint),
      body: json.encode({"order_id": orderId.toString()}),
    );
    log(response.body);
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      if (jsonResponse['status'] == 'success' || (jsonResponse['id'] != null)) {
        // Some APIs return directly the object, some inside 'data'.
        // The user didn't specify the wrapper, but usually it is direct or inside 'data'.
        // Looking at getAllOrders: json.decode(response.body)["data"]
        // The user said: "which will be this response from the endpoint" and pasted the class.
        // And the class `fromJson` expects `Map<String, dynamic> json`.
        // I'll assume the response body IS the json or it's inside `data`.
        // Let's look at `fromJson` logic. `json['id']`.
        // If the response is wrapped, I might need to unwrap.
        // Let's assume it might be wrapped in 'data' or just flat.
        // Given `getAllOrders` uses `["data"]`, let's try to check.
        // But the user prompt says: "use this endpoint with this request... i should navigate to a new screen... import ... class OrderDetailsResponse ... which will be this response from the endpoint".
        // The `OrderDetailsResponse.fromJson` implementation accesses `json['id']`, `json['products']` etc.
        // If `getAllOrders` response structure is standard, then `get_order_details` might also be standard.
        // Let's try to parse `response.body`.
        // I'll add a safety check.
        log(response.body);
        var data = json.decode(response.body);
        // If data is a list, that's wrong (should be single). If data['data'] exists, maybe use that.
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // It might be nested.
          return OrderDetailsResponse.fromJson(data['data']);
        }
        return OrderDetailsResponse.fromJson(data);
      } else {
        // Fallback if status is not success but we have data?
        return OrderDetailsResponse.fromJson(json.decode(response.body));
      }
    } else {
      throw ServerException();
    }
  }
}
