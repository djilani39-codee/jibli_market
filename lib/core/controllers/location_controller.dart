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
  /// ========================
  /// 📍 GET CURRENT ADDRESS
  /// ========================
  Future<Address?> getCurrentAddress() async {
    final hasPermission = await _checkPermission();
    if (!hasPermission) return null;

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final geoData = await Geocoder2.getDataFromCoordinates(
        latitude: position.latitude,
        longitude: position.longitude,
        googleMapApiKey: "AIzaSyDDtCbWd0nfW9mT7ls4K1GePOWFavRVEcQ", // ⚠️ لا تضعه مباشرة بالإنتاج
      );

      return Address()
        ..latitude = position.latitude
        ..longitude = position.longitude
        ..description = geoData.toString()
        ..address =
            '${geoData.state}, ${geoData.city}, ${geoData.streetNumber}';
    } catch (e) {
      return null;
    }
  }

  /// ========================
  /// 🔐 PERMISSION
  /// ========================
  Future<bool> _checkPermission() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return false;
      }

      final permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await Geolocator.openLocationSettings();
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
