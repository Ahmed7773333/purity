import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';

abstract class SignupRemoteData {
  Future<Map<dynamic, dynamic>> userSignup(
      String name, String phone, String password, String inviteCode);
}

class SignupRemoteDataImpl extends SignupRemoteData {
  final http.Client client;

  SignupRemoteDataImpl({
    required this.client,
  });

  @override
  Future<Map<dynamic, dynamic>> userSignup(
      String name, String phone, String password, String inviteCode) async {
    var body = {
      "name": name,
      "phone": phone,
      "password": password,
      "invite_code": inviteCode.length == 6 ? inviteCode : null,
      "device_token": LocalData.data.getDeviceToken
    };
    log(body.toString());
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.signupEndPoint),
      body: json.encode(body),
    );
    var responseBody = json.decode(response.body) as Map;
    return responseBody;
  }
}
