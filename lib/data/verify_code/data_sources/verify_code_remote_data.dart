import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class VerifyCodeRemoteData {
  Future<bool> verifyCode(String token, String verifyCode);
}

class VerifyCodeRemoteDataImpl extends VerifyCodeRemoteData {
  final http.Client client;

  VerifyCodeRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> verifyCode(String token, String verifyCode) async {
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json;charset=UTF-8',
      'Charset': 'utf-8'
    };
    var body = {"verify": verifyCode};
    log("VerifyCode Request: $body");
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.verifyCodeEndPoint),
      body: json.encode(body),
      headers: headers,
    );
    log("VerifyCode Response: ${response.body}");
    if (response.statusCode == 200) {
      bool success = (json.decode(response.body) as Map)["success"] == 1;
      return success;
    } else {
      throw ServerException();
    }
  }
}
