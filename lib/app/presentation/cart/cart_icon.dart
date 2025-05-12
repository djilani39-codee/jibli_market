import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/presentation/cart/cart_screen.dart';
import 'package:market/config/theme/extension.dart';

import '../../application/cart_bloc/cart_bloc.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Text(
                '(${state.products.length})',

              ),
              const Icon(IconlyBroken.bag_2),
            ],
          ),
        ).ripple(() {
          Navigator.pushNamed(context, CartScreen.route);
        });
      },
    );
  }
}
