import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/core/controllers/location_controller.dart';
import 'package:market/core/api_service.dart';

import '../../../app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../../app/locator.dart';
import '../../../data/services/delivery_cost/delivery_cost_service.dart';
import '../../../models/address.dart';

class GetDeliveryFeeViewModel extends Cubit<BaseState<DeliveryFeeState>> {
  GetDeliveryFeeViewModel() : super(BaseState());

  /// The delivery price only depends on the address, market and offer.
  /// Cache it briefly so re-opening the cart does not hit the backend (and,
  /// through it, Google Maps) again for the same values.
  static const Duration _cacheTtl = Duration(minutes: 5);

  static final Map<String, _CachedDeliveryFee> _cache = {};

  bool _isFetching = false;

  Future<void> fetchDeliveryFee({
    required String id,
    required String? offerId,
    bool forceRefresh = false,
  }) async {
    // Ignore overlapping requests (double taps, provider rebuilds, ...).
    if (_isFetching) {
      return;
    }
    _isFetching = true;
    emit(state.copyWith(isLoading: true, isSuccess: false));

    try {
      final address = await sl<LocationController>().getCurrentCoordinates();
      if (address == null) {
        emit(state.copyWith(isLoading: false, isSuccess: false));
        return;
      }

      final cacheKey = _cacheKey(id: id, offerId: offerId, address: address);
      final cached = _cache[cacheKey];
      if (!forceRefresh &&
          cached != null &&
          DateTime.now().difference(cached.cachedAt) < _cacheTtl) {
        emit(state.copyWith(
          isLoading: false,
          data: DeliveryFeeState(deliveryInfo: cached.info),
          isSuccess: true,
        ));
        return;
      }

      await apiInterceptor(
        apiCall: () async {
          final result = await getDeliveryFeeService(
            address: address,
            id: id,
            offerId: offerId,
          );
          _cache[cacheKey] = _CachedDeliveryFee(result);
          emit(state.copyWith(
            isLoading: false,
            data: DeliveryFeeState(deliveryInfo: result),
            isSuccess: true,
          ));
        },
        orElse: (error) {
          emit(state.copyWith(
            isLoading: false,
            exception: error,
            isSuccess: false,
          ));
        },
      );
    } catch (_) {
      emit(state.copyWith(isLoading: false, isSuccess: false));
    } finally {
      _isFetching = false;
    }
  }

  String _cacheKey({
    required String id,
    required String? offerId,
    required Address address,
  }) {
    // ~11m precision is enough to identify the same delivery location.
    final lat = address.latitude?.toStringAsFixed(4) ?? '';
    final lng = address.longitude?.toStringAsFixed(4) ?? '';
    return '$id|${offerId ?? ''}|$lat,$lng';
  }

  void setFreeDelivery() {
    emit(state.copyWith(
        data: state.data?.copyWith(freeDelivery: true), isSuccess: true));
  }
}

class _CachedDeliveryFee {
  final DeliveryInfo info;
  final DateTime cachedAt;

  _CachedDeliveryFee(this.info) : cachedAt = DateTime.now();
}

class DeliveryFeeState {
  final DeliveryInfo? deliveryInfo;
  final bool freeDelivery;

  DeliveryFeeState({required this.deliveryInfo, this.freeDelivery = false});

  copyWith({DeliveryInfo? deliveryInfo, bool? freeDelivery}) =>
      DeliveryFeeState(
        deliveryInfo: deliveryInfo ?? this.deliveryInfo,
        freeDelivery: freeDelivery ?? this.freeDelivery,
      );
}
