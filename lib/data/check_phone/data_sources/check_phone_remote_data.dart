import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';

abstract class CheckPhoneRemoteData {
  Future<Map<dynamic, dynamic>> checkPhone(String phone);
}

class CheckPhoneRemoteDataImpl extends CheckPhoneRemoteData {
  final http.Client client;

  CheckPhoneRemoteDataImpl({
    required this.client,
  });

  @override
  Future<Map<dynamic, dynamic>> checkPhone(String phone) async {
    var body = {"phone": '+2$phone'};
    log("CheckPhone Request: $body");
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.checkPhoneEndPoint),
      body: json.encode(body),
    );
    log("CheckPhone Response: ${response.body}");
    var responseBody = json.decode(response.body) as Map;
    return responseBody;
  }
}
