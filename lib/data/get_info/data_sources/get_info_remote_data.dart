import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/info/info_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetInfoRemoteData {
  Future<InfoResponse> getInfo();
}

class GetInfoRemoteDataImpl implements GetInfoRemoteData {
  final http.Client client;

  GetInfoRemoteDataImpl({required this.client});

  @override
  Future<InfoResponse> getInfo() async {
    final response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getInfoEndPoint),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return InfoResponse.fromJson(json.decode(response.body));
    } else {
      throw ServerException();
    }
  }
}
