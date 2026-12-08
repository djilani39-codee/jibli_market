import 'dart:math';

import 'package:geolocator/geolocator.dart';
import 'package:geocoder2/geocoder2.dart';
import 'package:injectable/injectable.dart';

import '../../models/address.dart';
import '../../models/delivery_price.dart';
import '../../models/market.dart';

/// 👇 عدل حسب موديلك

@singleton
class LocationController {
  /// Reverse geocoding is a paid Google API call. Keep the result briefly so
  /// opening the cart, refreshing it, or placing an order does not bill the
  /// same address again and again.
  static const Duration _addressCacheTtl = Duration(minutes: 5);

  Address? _cachedAddress;
  DateTime? _cachedAddressAt;

  /// ========================
  /// 📍 GET CURRENT COORDINATES (NO BILLED GEOCODING)
  /// ========================
  ///
  /// Use this when only latitude/longitude are needed. The markets and delivery
  /// endpoints accept coordinates directly, so there is no reason to call the
  /// paid Google Geocoding API for them.
  Future<Address?> getCurrentCoordinates() async {
    final position = await _getCurrentPosition();
    if (position == null) return null;

    return Address()
      ..latitude = position.latitude
      ..longitude = position.longitude;
  }

  /// ========================
  /// 📍 GET CURRENT ADDRESS
  /// ========================
  Future<Address?> getCurrentAddress({bool forceRefresh = false}) async {
    final cached = _cachedAddress;
    final cachedAt = _cachedAddressAt;
    if (!forceRefresh &&
        cached != null &&
        cachedAt != null &&
        DateTime.now().difference(cachedAt) < _addressCacheTtl) {
      return cached;
    }

    final position = await _getCurrentPosition();
    if (position == null) return null;

    try {
      final geoData = await Geocoder2.getDataFromCoordinates(
        latitude: position.latitude,
        longitude: position.longitude,
        googleMapApiKey:
            "AIzaSyDDtCbWd0nfW9mT7ls4K1GePOWFavRVEcQ", // ⚠️ لا تضعه مباشرة بالإنتاج
      );

      final address = Address()
        ..latitude = position.latitude
        ..longitude = position.longitude
        ..description = geoData.toString()
        ..address =
            '${geoData.state}, ${geoData.city}, ${geoData.streetNumber}';

      _cachedAddress = address;
      _cachedAddressAt = DateTime.now();
      return address;
    } catch (e) {
      return null;
    }
  }

  Future<Position?> _getCurrentPosition() async {
    final hasPermission = await _checkPermission();
    if (!hasPermission) {
      try {
        return await Geolocator.getLastKnownPosition();
      } catch (_) {
        return null;
      }
    }

    try {
      final lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null) return lastKnown;
    } catch (_) {}

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 8),
      );
    } catch (_) {
      try {
        return await Geolocator.getLastKnownPosition();
      } catch (_) {
        return null;
      }
    }
  }

  /// ========================
  /// 🔐 PERMISSION
  /// ========================
  Future<bool> _checkPermission() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        try {
          await Geolocator.openLocationSettings();
        } catch (_) {}
        // Keep trying; some devices still return a last known position.
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        try {
          await Geolocator.openLocationSettings();
        } catch (_) {}
        return false;
      }

      return true;
    } catch (_) {
      return false;
    }
  }

  /// ========================
  /// 📏 DISTANCE (KM)
  /// ========================
  double distanceBetween(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    const earthRadius = 6378137.0;

    final dLat = _toRadians(endLat - startLat);
    final dLng = _toRadians(endLng - startLng);

    final a = pow(sin(dLat / 2), 2) +
        pow(sin(dLng / 2), 2) *
            cos(_toRadians(startLat)) *
            cos(_toRadians(endLat));

    final c = 2 * asin(sqrt(a));

    return (earthRadius * c) / 1000; // KM
  }

  double _toRadians(double degree) => degree * pi / 180;

  /// ========================
  /// 🚚 DELIVERY PRICE
  /// ========================
  int getDeliveryPrice({
    required Address address,
    required Market market,
    required List<DeliveryPrice> prices,
  }) {
    if (address.latitude == null || address.longitude == null) {
      return -1;
    }

    final distance = distanceBetween(
      address.latitude!,
      address.longitude!,
      double.tryParse(market.latitude) ?? 0,
      double.tryParse(market.longitude) ?? 0,
    );

    for (final item in prices) {
      final from = double.tryParse(item.from ?? '');
      final to = double.tryParse(item.to ?? '');
      final price = int.tryParse(item.price ?? '');

      if (from == null || to == null || price == null) continue;

      if (distance >= from && distance <= to) {
        return price;
      }
    }

    return -1;
  }
}
