import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/exchange/exchange_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetExchangesRemoteData {
  Future<List<ExchangeModel>> getExchanges(int userId);
}

class GetExchangesRemoteDataImpl extends GetExchangesRemoteData {
  final http.Client client;

  GetExchangesRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<ExchangeModel>> getExchanges(int userId) async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getAllExchangesEndPoint),
      body: json.encode({"user_id": userId}),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["data"] as List;
      final List<ExchangeModel> cartProductModels = decodeJson
          .map<ExchangeModel>((json) => ExchangeModel.fromJson(json))
          .toList();
      return cartProductModels;
    } else if (response.body.contains('No Exchanges found')) {
      return [];
    } else {
      throw ServerException();
    }
  }
}
