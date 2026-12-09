import '../../app/locator.dart';
import '../../data/local_data_source/local_data_source.dart';
import '../../data/local_data_source/locale_data_keys.dart';
import '../../models/gift.dart';
import '../../models/wheel_state.dart';

class Constants {
  /// Prizes come from the server (`wheel_of_fortune.rewards`), which is
  /// managed from the admin panel. Falls back to the built-in list when the
  /// server sends none.
  static List<Reward> current() {
    final raw = sl<LocalDataSource>()
        .getValue(LocaleDataKeys.wheel_of_fortune, defaultValue: null);
    final serverRewards =
        raw != null ? WheelState.fromJson(raw).rewards : const <Reward>[];
    return serverRewards.isNotEmpty ? serverRewards : fortuneValues;
  }

  static List<Reward> get fortuneValues => const <Reward>[
        Reward(type: RewardType.freeDelivery, value: 0, title: 'توصيل مجاني'),
        Reward(type: RewardType.gift, value: 0, title: 'كريب بنان'),
        Reward(type: RewardType.gift, value: 0, title: 'شوكولا ميلكا'),
        Reward(type: RewardType.discount, value: 150, title: 'خصم 150 دج'),
        Reward(type: RewardType.gift, value: 0, title: 'شوكولا مومنت'),
        Reward(type: RewardType.gift, value: 0, title: '1 كيلو موز'),
        Reward(type: RewardType.freeDelivery, value: 0, title: 'توصيل مجاني'),
        Reward(type: RewardType.gift, value: 0, title: 'عشاء كامل ل 4 أشخاص'),
      ];
}
