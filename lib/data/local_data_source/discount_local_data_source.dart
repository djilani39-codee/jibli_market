
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/keys.dart';
import '../../../../models/gift.dart';

@lazySingleton
class DiscountStorageController {
  final FlutterSecureStorage _storage;

  DiscountStorageController([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  /// خيار Android مشترك (مرة وحدة بدل التكرار)
  static const _androidOptions =
      AndroidOptions(encryptedSharedPreferences: true);

  /// ========================
  /// 📅 SAVE SPIN DATE
  /// ========================
  Future<void> saveSpinDate(DateTime date) async {
    await _storage.write(
      key: Keys.date,
      value: date.toIso8601String(),
      aOptions: _androidOptions,
    );
  }

  /// ========================
  /// 📅 GET SPIN DATE
  /// ========================
  Future<DateTime?> getSpinDate() async {
    final value = await _storage.read(
      key: Keys.date,
      aOptions: _androidOptions,
    );

    if (value == null) return null;

    return DateTime.tryParse(value);
  }

  /// ========================
  /// ⭐ SAVE POINTS
  /// ========================
  Future<void> savePoints(int points) async {
    await _storage.write(
      key: Keys.points,
      value: points.toString(),
      aOptions: _androidOptions,
    );
  }

  /// ========================
  /// ⭐ GET POINTS
  /// ========================
  Future<int> getPoints() async {
    final value = await _storage.read(
      key: Keys.points,
      aOptions: _androidOptions,
    );

    return int.tryParse(value ?? '') ?? 0;
  }

  /// ========================
  /// 🎁 SAVE REWARD
  /// ========================
  Future<void> saveReward(Reward reward) async {
    await _storage.write(
      key: Keys.reward,
      value: reward.value.toString(),
      aOptions: _androidOptions,
    );
  }

  /// ========================
  /// 🎁 GET REWARD
  /// ========================
  Future<Reward?> getReward() async {
    final value = await _storage.read(
      key: Keys.reward,
      aOptions: _androidOptions,
    );

    final intValue = int.tryParse(value ?? '');
    if (intValue == null) return null;

    if (intValue < 1000) {
      return Reward(
        type: RewardType.discount,
        value: intValue,
      );
    }

    return const Reward(
      type: RewardType.freeDelivery,
      value: 1000,
    );
  }

  /// ========================
  /// ❌ DELETE REWARD
  /// ========================
  Future<void> deleteReward() async {
    await _storage.delete(
      key: Keys.reward,
      aOptions: _androidOptions,
    );
  }
}
