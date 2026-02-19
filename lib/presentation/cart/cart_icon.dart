import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/theme/extension.dart';

import '../../app/application/cart_bloc/cart_bloc.dart';
import '../../app/router.dart';
import 'cart_screen.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox();
    // return BlocBuilder<CartBloc, CartState>(
    //   builder: (context, state) {
    //     return Container(
    //       decoration: const BoxDecoration(
    //         shape: BoxShape.circle,
    //         color: Colors.white,
    //       ),
    //       padding: const EdgeInsets.all(15.0),
    //       child: Row(
    //         children: [
    //           Text(
    //             '(${state.products.length})',
    //           ),
    //           const Icon(IconlyBroken.bag_2),
    //         ],
    //       ),
    //     ).ripple(() {
    //       context.pushNamed(Routes.cart.name);
    //       // Navigator.pushNamed(context, CartScreen.route);
    //     });
    //   },
    // );
  }
}
