import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/order_bloc/order_bloc.dart';
import 'package:market/app/application/order_cubit/order_cubit.dart';
import 'package:market/app/infrastructure/repositories/order_repository.dart';
import 'package:market/app/locator.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:market/presentation/main/views/main_view.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/paged_state/paged_state.dart';
import '../../../../models/order.dart';
import '../widgets/error_state_widget.dart';
import 'order_tile.dart';

class HistoryOrderViews extends StatefulWidget {
  const HistoryOrderViews({
    super.key,
    // required this.pagingController,
    // required this.jumbToAddOrder
  });

  // final PagingController<int, Order> pagingController;

  // final Function() jumbToAddOrder;

  @override
  State<HistoryOrderViews> createState() => _HistoryOrderViewsState();
}

class _HistoryOrderViewsState extends State<HistoryOrderViews> {
  final PagingController<int, OrderM> pagingController =
      PagingController<int, OrderM>(firstPageKey: 1);
  final viewMode = HistoryOrderVm();

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      viewMode.getOrders(pageKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: viewMode,
      child: BlocListener<HistoryOrderVm, PagedState<OrderM>>(
        listener: (context, state) {
          final result = state.maybeWhen(
            orElse: () => {},
            error: (e) => {pagingController.error = e},
            pageLoaded: (data, page) =>
                {pagingController.appendPage(data, page)},
            lastPageLoaded: (data) => {pagingController.appendLastPage(data)},
          );
        },
        child: RefreshIndicator.adaptive(
          onRefresh: () async {
            pagingController.refresh();
          },
          child: PagedListView<int, OrderM>.separated(
            pagingController: pagingController,
            padding: EdgeInsets.all(8),
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) => OrderTile(order: item),
              noItemsFoundIndicatorBuilder: (context) => Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: UtilsStateWidget.empty(
                    message: 'u_dont_have_any_order'.tr(),
                    buttonText: 'add_new_order'.tr(),
                    onRetry: () {
                      MainView.navigationShell?.goBranch(1);
                    },
                  )),
              firstPageErrorIndicatorBuilder: (context) => _buildErrorWidget(),
              firstPageProgressIndicatorBuilder: (context) =>
                  _buildLoadingWidget(),
              newPageProgressIndicatorBuilder: (context) => SizedBox(
                width: 30,
                height: 30,
                child: Padding(
                    padding: const EdgeInsets.only(bottom: 20.0, top: 20.0),
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation<Color>(scheme.primary),
                    )),
              ),
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
          ),
        ),
      ),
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
            onTap: () => pagingController.refresh(),
            text: 'refresh'.tr(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildOrdersList(List<OrderM> orders) {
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
      child: Column(children: [
        for (var i = 0; i < 5; i++)
          Container(
            margin: const EdgeInsets.all(4),
            height: context.height / 5,
            width: double.infinity,
            color: Colors.grey,
          )
      ]),
    );
  }
}
