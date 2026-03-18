import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:purity/core/utilities/app_strings.dart';
import 'package:purity/core/entities_models/zone/zone_model.dart';

abstract class ZoneRemoteData {
  Future<List<ZoneModel>> getAllZones();
}

class ZoneRemoteDataImpl implements ZoneRemoteData {
  final http.Client client;

  ZoneRemoteDataImpl({required this.client});

  @override
  Future<List<ZoneModel>> getAllZones() async {
    final response = await client.get(
      Uri.https(AppStrings.baseUrl, '/purity/api/v1/zone/read_all.php'),
    );
    log(response.body);
    if (response.statusCode == 200) {
      try {
        final jsonResponse = json.decode(response.body);
        final zoneResponse = ZoneResponse.fromJson(jsonResponse);
        return zoneResponse.data ?? [];
      } catch (e) {
        log('Error parsing zones: $e');
        throw Exception('Failed to load zones');
      }
    } else {
      throw Exception('Failed to load zones');
    }
  }
}
