import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/package/package_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

import '../../../core/entities_models/oil_package/package_model.dart';

abstract class GetPackagesRemoteData {
  Future<List<PackageModel>> getPackages();
  Future<List<OilPackage>> getOilPackages();
}

class GetPackagesRemoteDataImpl extends GetPackagesRemoteData {
  final http.Client client;

  GetPackagesRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<PackageModel>> getPackages() async {
    try {
      var response = await client.post(
        Uri.https(AppStrings.baseUrl, AppStrings.getPackagesEndPoint),
      );
      if (response.statusCode == 200) {
        final List decodeJson = json.decode(response.body) as List;

        List<PackageModel> packageModels = decodeJson
            .map<PackageModel>((json) => PackageModel.fromJson(json))
            .toList();

        packageModels =
            packageModels.where((element) => element.active == 1).toList();

        return packageModels;
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<List<OilPackage>> getOilPackages() async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getOilPackagesEndPoint),
    );
    if (response.statusCode == 200) {
      return OilPackagesResponse.fromJson(json.decode(response.body)).data;
    } else {
      throw ServerException();
    }
  }
}
