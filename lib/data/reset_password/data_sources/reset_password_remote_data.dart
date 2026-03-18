import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';

abstract class ResetPasswordRemoteData {
  Future<Map<dynamic, dynamic>> resetPassword(String phone, String password);
}

class ResetPasswordRemoteDataImpl extends ResetPasswordRemoteData {
  final http.Client client;

  ResetPasswordRemoteDataImpl({
    required this.client,
  });

  @override
  Future<Map<dynamic, dynamic>> resetPassword(
      String phone, String password) async {
    var body = {"phone": '+2$phone', "password": password};
    log("ResetPassword Request: $body");
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.resetPasswordEndPoint),
      body: json.encode(body),
    );
    log("ResetPassword Response: ${response.body}");
    var responseBody = json.decode(response.body) as Map;
    return responseBody;
  }
}
