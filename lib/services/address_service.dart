import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/geo_cordinates_model.dart';
import 'package:movegui_core/services/api_service.dart';
import 'package:movegui_core/services/location_service.dart';

class AddressService {
  final ApiService api;

  AddressService({required this.api, required this.locationService});
  final LocationService locationService;

  Future<GeoCordinatesModel?> getCoordinates(String address) async {
    final url =
        '${api.env.baseUrl}/movegui-253e0/us-central1/geocodeAddress'
        '?address=${Uri.encodeComponent(address)}';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return GeoCordinatesModel(
        longitude: data['longitude'],
        latitude: data['latitude'],
      );
    }

    return null;
  }

  Future<AddressModel?>? getCurrentAddress({
    required double latitude,
    required double longitude,
    AddressModel? currentAddress,
  }) async {
    return await locationService.getAddressFromPosition(
      latitude,
      longitude,
      currentAddress,
    );
  }
}
