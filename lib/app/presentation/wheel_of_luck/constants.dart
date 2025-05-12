import '../../infrastructure/models/gift.dart';

class Constants {
  static List<Reward> get fortuneValues => const <Reward>[
        Reward(type: RewardType.freeDelivery, value: 1000, title: 'توصيل مجاني'),
        Reward(type: RewardType.discount, value: 100, title: 'خصم 100 دج'),
        Reward(type: RewardType.discount, value: 200, title: 'خصم 200 دج'),
        Reward(type: RewardType.discount, value: 300, title: 'خصم 300 دج'),
        Reward(type: RewardType.discount, value: 400, title: 'خصم 400 دج'),
        Reward(type: RewardType.discount, value: 500, title: 'خصم 500 دج'),
      ];
}
