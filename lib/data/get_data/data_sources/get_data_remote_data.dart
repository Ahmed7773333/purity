import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/local_data/local_data.dart';

abstract class GetDataRemoteData {
  Future<bool> getData(String token);
}

class GetDataRemoteDataImpl extends GetDataRemoteData {
  final http.Client client;

  GetDataRemoteDataImpl({
    required this.client,
  });

  @override
  Future<bool> getData(String token) async {
    var headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json;charset=UTF-8',
      'Charset': 'utf-8'
    };
    try {
      var response = await client.post(
        Uri.https(AppStrings.baseUrl, AppStrings.getDataEndPoint),
        headers: headers,
      );
      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body) as Map;
        final user = responseBody["user"];
        final info = responseBody["info"];
        bool success = user["success"] == 1;

        if (success) {
          LocalData.data.cacheUser(jsonEncode(user['user']));
          LocalData.data.cacheInfo(jsonEncode(info));
        }
        return success;
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }
}
