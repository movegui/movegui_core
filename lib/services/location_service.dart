import 'dart:convert';
import 'dart:math';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/geo_cordinates_model.dart';
import 'package:movegui_core/services/api_service.dart';

import 'package:uuid/uuid.dart';

typedef LocationRequestCaller =
    Future<Map<String, dynamic>> Function(Map<String, dynamic> data);

class LocationService {
  final ApiService api;

  LocationService({required this.api});
  AddressModel? currentAdress;

  Future<Position?> getCurrentPosition() async {
    try {
      // Vérifier si le service de localisation est disponible
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        return null;
      }

      // Vérifier les permissions
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      // Récupérer la position
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
    } catch (e) {
      debugPrint('Error getting current position: $e');
      return null;
    }
  }

  /*
  Future<Position?> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // GPS activé ?
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return null;
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      return null;
    }

    if (MyPlatform.getCurrentPlatform() == PlatformEnum.sdk &&
        (Platform.isAndroid || Platform.isIOS)) {
      return Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
    }

    return Geolocator.getCurrentPosition(
      //   locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }
  */

  Future<AddressModel?> getAddressFromPosition(
    double? latitude,
    double? longitude,
    AddressModel? currentAdress,
  ) async {
    try {
      if (latitude == null || longitude == null) {
        return null;
      }
      if (currentAdress != null) {
        if (currentAdress.geoCordinates?.latitude == latitude &&
            currentAdress.geoCordinates?.longitude == longitude) {
          return currentAdress;
        }
      }
      if (kIsWeb) {
        // longitude = -13.648931778824837;
        // latitude = 9.58162511432078;
        final myplace = await getAdressFromGeoCordinates(latitude, longitude);
        return myplace ?? AddressModel.getDaulftObject();
      }

      final placemarks = await Geocoding().placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isEmpty) {
        final myplace = await getAdressFromGeoCordinates(latitude, longitude);
        return myplace ?? AddressModel.getDaulftObject();
      }

      final place = placemarks.first;

      return AddressModel(
        address: place.street!,
        id: Uuid().v4(),
        name: 'ot_${place.street!}',
        createdAt: DateTime.now(),
        district: place.subLocality!,
        minucipality: place.locality!,
        adressType: AdressType.other,
        ville: place.administrativeArea,
      );
    } catch (e) {
      return null;
    }
  }

  Future<AddressModel?> getAdressFromGeoCordinates(
    double latitude,
    double longitude,
  ) async {
    final url =
        '${api.env.baseUrl}/movegui-253e0/us-central1/addressFromGeoCoord'
        '?latitude=$latitude&longitude=$longitude';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final addresses = data['address'].toString().split(',');

      if (addresses.length > 7) {
        final addressModel = AddressModel(
          address: '${addresses[0]} ${addresses[1]}',
          id: Uuid().v4(),
          name: 'ot_${addresses[0]} ${addresses[1]}',
          createdAt: DateTime.now(),
          district: addresses[2],
          minucipality: addresses[3],
          geoCordinates: GeoCordinatesModel(
            longitude: longitude,
            latitude: latitude,
          ),
          adressType: AdressType.other,
          ville: addresses[3],
        );
        currentAdress = addressModel;
      }
      return currentAdress;
    }
    return null;
  }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadius = 6371; // km

    double dLat = _degToRad(lat2 - lat1);
    double dLon = _degToRad(lon2 - lon1);

    double a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) *
            cos(_degToRad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  double _degToRad(double degree) {
    return degree * pi / 180;
  }

  Future<Map<String, dynamic>> createLocationRequest({
    required EstablishmentType estatblishmentType,
    required String name,
    required String id,
    LocationRequestCaller? caller,
  }) async {
    final data = {
      'targetType': estatblishmentType.toJson(),
      'targetName': name.trim(),
      'targetId': id.trim(),
    };

    if (caller != null) {
      return caller(data);
    }

    final callable = FirebaseFunctions.instanceFor(
      region: 'us-central1',
    ).httpsCallable('createLocationRequest');

    final result = await callable.call(data);

    return Map<String, dynamic>.from(result.data as Map);
  }
}
