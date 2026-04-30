import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';

abstract class AddAddressRemoteData {
  Future<bool> addAddress(int userId, String addressJson);
}

class AddAddressRemoteDataImpl implements AddAddressRemoteData {
  final http.Client client;

  AddAddressRemoteDataImpl({required this.client});

  @override
  Future<bool> addAddress(int userId, String addressJson) async {
    final body = {"user_id": userId, "address": addressJson};
    log(body.toString());

    final response = await client.post(
      Uri.https(AppStrings.baseUrl, '/purity/api/v1/auth/add_user_address.php'),
      body: json.encode(body),
    );
    log(
      "url: ${Uri.https(AppStrings.baseUrl, '/purity/api/v1/auth/add_user_address.php')}",
    );
    log("body: ${body.toString()}");
    log("response.body: ${response.body}");
    log("response.statusCode: ${response.statusCode}");
    log("response.headers: ${response.headers}");

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      if (jsonResponse['success'] == 1) {
        // Update local user data if returned?
        // The example response showed "user": {...}
        // So we should specific update LocalData user
        if (jsonResponse['user'] != null) {
          await LocalData.data.cacheUser(json.encode(jsonResponse['user']));
        }
        return true;
      }
    }
    return false;
  }
}
