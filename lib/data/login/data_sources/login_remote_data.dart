import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';

abstract class LoginRemoteData {
  Future<Map<dynamic, dynamic>> userLogin(String phone, String password);
}

class LoginRemoteDataImpl extends LoginRemoteData {
  final http.Client client;

  LoginRemoteDataImpl({
    required this.client,
  });

  @override
  Future<Map<dynamic, dynamic>> userLogin(String phone, String password) async {
    var body = {
      "phone": phone,
      "password": password,
      "device_token": LocalData.data.getDeviceToken
    };
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.loginEndPoint),
      body: json.encode(body),
    );
    var responseBody = json.decode(response.body) as Map;
    return responseBody;
  }
}
