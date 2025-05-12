import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/order_bloc/order_bloc.dart';
import 'package:market/app/presentation/home/tabs/orders/order_tile.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../infrastructure/models/order.dart';

class OrderTab extends StatefulWidget {
  const OrderTab({Key? key}) : super(key: key);

  @override
  State<OrderTab> createState() => _OrderTabState();
}

class _OrderTabState extends State<OrderTab> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        if (state.orderState == OrderStates.loading) {
          return _buildLoadingWidget();
        } else if (state.orderState == OrderStates.error) {
          if (state.orders.isEmpty) {
            return _buildErrorWidget();
          } else {
            return _buildOrdersList(state.orders);
          }
        } else {
          return _buildOrdersList(state.orders);
        }
      },
    );
  }

  Widget _buildErrorWidget() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/lottie/error.json',
            width: context.width / 2,
          ),
          Text(
            'connection_error'.tr(),
            textAlign: TextAlign.center,
          ),
          MButton(
            onTap: () =>
                context.read<OrderBloc>().add(OnGetAllOrdersRequested()),
            text: 'refresh'.tr(),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersList(List<Order> orders) {
    if (orders.isNotEmpty) {
      return ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return OrderTile(order: order);
          });
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/empty-box.json',
              width: context.width * 0.70,
              repeat: false,
            ),
            const SizedBox(height: 30),
             Text('u_dont_have_any_order'.tr())
          ],
        ),
      );
    }
  }

  Widget _buildLoadingWidget() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            var itemHeight = context.height / 5;
            return Container(
              margin: const EdgeInsets.all(4),
              height: itemHeight,
              width: double.infinity,
              color: Colors.grey,
            );
          }),
    );
  }
}
