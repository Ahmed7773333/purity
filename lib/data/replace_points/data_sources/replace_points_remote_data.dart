import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class ReplacePointsRemoteData {
  Future<bool> replacePoints(int userId, String type, double value);
}

class ReplacePointsRemoteDataImpl extends ReplacePointsRemoteData {
  final http.Client client;

  ReplacePointsRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> replacePoints(int userId, String type, double value) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.replacePointsEndPoint),
      body: json.encode({"user_id": userId, "type": type, "value": value}),
    );
    if (response.statusCode == 200) {
      bool success = (json.decode(response.body) as Map)["success"] == 1;
      return success;
    } else {
      throw ServerException();
    }
  }
}
