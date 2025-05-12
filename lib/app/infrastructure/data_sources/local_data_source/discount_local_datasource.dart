import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/models/gift.dart';

import '../../../../config/constants/keys.dart';

@lazySingleton
class DiscountLocalDataSource {
  final FlutterSecureStorage _secureStorage;

  DiscountLocalDataSource(this._secureStorage);

  Future<void> saveSpinDate(DateTime date) async {
    await _secureStorage.write(
        key: Keys.date,
        value: date.toString(),
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));
  }

  Future<void> savePoints(int points) async {
    await _secureStorage.write(
        key: Keys.points,
        value: points.toString(),
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));
  }

  Future<int> getPoints() async {
    String? points = await _secureStorage.read(
        key: Keys.points,
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));

    if (points == null) {
      return 0;
    } else {
      return int.parse(points);
    }
  }

  Future<String?> getSpinDate() async {
    return await _secureStorage.read(
        key: Keys.date,
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));
  }

  Future<void> saveReward(Reward reward) async {
    await _secureStorage.write(
        key: Keys.reward,
        value: reward.value.toString(),
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));
  }

  Future<void> deleteReward() async {
    await _secureStorage.delete(
        key: Keys.reward,
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));
  }

  Future<Reward?> getReward() async {
    String? value = await _secureStorage.read(
        key: Keys.reward,
        aOptions: const AndroidOptions(encryptedSharedPreferences: true));

    if (value != null) {
      if (int.parse(value) < 1000) {
        return Reward(type: RewardType.discount, value: int.parse(value));
      } else {
        return const Reward(type: RewardType.freeDelivery, value: 1000);
      }
    } else {
      return null;
    }
  }
}
