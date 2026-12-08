import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/data/local_data_source/cart_utils.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../app/locator.dart';
import '../../app/router.dart';
import 'cart_screen.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
      builder: (context, child) {
        final products = sl<CartUtils>().products;
        final count = products.length;
        final firstMarket = count > 0 ? products.first.product.market : null;

        return Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('($count)'),
              const SizedBox(width: 6),
              const Icon(IconlyBroken.bag_2),
            ],
          ),
        ).ripple(() {
          if (count == 0) {
            return;
          }

          context.pushNamed(
            Routes.cart.name,
            extra: CartScreenArgs(
              marketID: firstMarket?.id ?? '',
              serviceFee: firstMarket?.serviceFee,
              preparationFee: firstMarket?.preparationFee,
              preparationFeeEnabled: firstMarket?.preparationFeeEnabled ?? false,
            ),
          );
        });
      },
    );
  }
}
