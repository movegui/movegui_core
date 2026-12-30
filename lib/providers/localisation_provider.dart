import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:movegui_core/services/location_service.dart';

class LocalisationProvider extends ChangeNotifier {
  final LocationService _locationService;

  LocalisationProvider(this._locationService);

  Position? _position;
  bool _isLoading = false;

  Position? get position => _position;
  bool get isLoading => _isLoading;
  bool get hasPosition => _position != null;

  Future<Position?> getCurrentPosition({bool forceRefresh = false}) async {
    if (_position != null && !forceRefresh) {
      return _position;
    }

    if (_isLoading) return null;

    _isLoading = true;
    notifyListeners();

    try {
      final position = await _locationService.getCurrentPosition();

      if (position != null) {
        _position = position;
        notifyListeners();
      }

      return position;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearPosition() {
    _position = null;
    notifyListeners();
  }
}
