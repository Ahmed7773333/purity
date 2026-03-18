import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/entities_models/contact/contact_model.dart';
import 'package:purity/core/helper/classes/errors/exceptions.dart';
import 'package:purity/core/utilities/app_strings.dart';

abstract class GetContactsRemoteData {
  Future<List<ContactModel>> getContacts();
}

class GetContactsRemoteDataImpl extends GetContactsRemoteData {
  final http.Client client;

  GetContactsRemoteDataImpl({
    required this.client,
  });

  @override
  Future<List<ContactModel>> getContacts() async {
    var response = await client.post(
      Uri.https(AppStrings.baseUrl, AppStrings.getAllContactsEndPoint),
    );
    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body)["data"] as List;
      final List<ContactModel> cartProductModels = decodeJson
          .map<ContactModel>((json) => ContactModel.fromJson(json))
          .toList();
      for (var element in cartProductModels) {
        log(element.type);
        log(element.value);
      }
      return cartProductModels;
    } else if (response.body.contains('No Contacts found')) {
      return [];
    } else {
      throw ServerException();
    }
  }
}
