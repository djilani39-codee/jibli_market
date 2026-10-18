import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/data/local_data_source/cart_Utils.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../app/locator.dart';
import '../../../app/router.dart';
import '../../../app/theme/text_styles.dart';
import '../../../models/category.dart';
import '../../../models/market.dart';
import '../../../presentation/cart/cart_screen.dart';
import 'colors.dart';
import 'ficon_button.dart';
import 'header_clip.dart';

class FAppBar extends SliverAppBar {
  final BuildContext context;
  final bool isCollapsed;
  final double expandedHeight;
  final double collapsedHeight;
  final AutoScrollController scrollController;
  final TabController tabController;
  final void Function(bool isCollapsed) onCollapsed;
  final void Function(int index) onTap;
  final Market market;
  final List<Category> categories;

  const FAppBar({
    Key? key,
    required this.context,
    required this.isCollapsed,
    required this.expandedHeight,
    required this.collapsedHeight,
    required this.scrollController,
    required this.onCollapsed,
    required this.onTap,
    required this.tabController,
    required this.market,
    required this.categories,
  }) : super(key: key, elevation: 4.0, pinned: true, forceElevated: true);

  @override
  Color? get backgroundColor => scheme.surface;

  @override
  Widget? get leading {
    return Center(
      child: FIconButton(
        size: 30,
        onPressed: () => context.pop(),
        backgroundColor: backgroundColor,
        icon: const Icon(Icons.arrow_back),
      ),
    );
  }

  @override
  List<Widget>? get actions {
    return [
      Center(
        child: FIconButton(
          size: 30,
          onPressed: () => context.pushNamed(Routes.cart.name,
              extra: CartScreenArgs(
                  marketID: market.id, serviceFee: market.serviceFee)),
          icon: ListenableBuilder(
            listenable: sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
            builder: (context, state) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: Text(
                      sl<CartUtils>().count.toString(),
                      style: TextStyles.caption.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                  const Icon(IconlyLight.bag_2),
                ],
              );
            },
          ),
          backgroundColor: backgroundColor,
        ),
      ),
    ];
  }

  @override
  Widget? get title {
    var textTheme = Theme.of(context).textTheme;
    return AnimatedOpacity(
      opacity: isCollapsed ? 0 : 1,
      duration: const Duration(milliseconds: 250),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            market.marketName(context),
            style: TextStyles.title.copyWith(color: Colors.black87),
          ),
          Text(
            market.address!,
            style: textTheme.bodySmall?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  @override
  PreferredSizeWidget? get bottom {
    return PreferredSize(
      preferredSize: const Size.fromHeight(48),
      child: Container(
        color: scheme.surface,
        child: TabBar(
          isScrollable: true,
          controller: tabController,
          tabAlignment: TabAlignment.start,
          indicatorPadding: const EdgeInsets.symmetric(horizontal: 0),
          // indicatorColor: scheme.primary,
          // labelColor: scheme.primary,
          // unselectedLabelColor: scheme.onSurface,
          // labelStyle: TextStyles.title,
          indicatorWeight: 3.0,
          tabs: categories.map((e) {
            return Tab(text: e.nam);
          }).toList(),
          onTap: onTap,
        ),
      ),
    );
  }

  @override
  Widget? get flexibleSpace {
    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final top = constraints.constrainHeight();
        final collapsedHeight =
            MediaQuery.of(context).viewPadding.top + kToolbarHeight + 48;
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          onCollapsed(collapsedHeight != top);
        });

        return FlexibleSpaceBar(
          collapseMode: CollapseMode.parallax,
          background: Column(
            children: [
              Stack(
                children: [
                  Column(
                    children: [
                      HeaderClip(market: market, context: context),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
