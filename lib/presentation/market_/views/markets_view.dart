import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/ui/mbutton.dart';
import '../../../app/application/market_categories_bloc/market_category_bloc.dart';
import '../../../models/market_category.dart';
import '../../market_details/widgets/categories_list.dart';
import '../../offers/offers_list.dart';
import '../../widgets/error_state_widget.dart';
import '../view_models/get_markets_view_model.dart';
import '../widgets/categories_list_widget.dart';
import '../widgets/market_tile.dart';

class MarketsViews extends StatefulWidget {
  const MarketsViews({super.key});

  @override
  State<MarketsViews> createState() => _MarketsTabState();
}

class _MarketsTabState extends State<MarketsViews>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget build(BuildContext context) {
    return BlocBuilder<GetAllMarketsViewModel,
        BaseState<ResponseMarketCategory>>(
      builder: (context, state) {
        if (state.isLoading) {
          return _buildLoadingWidget();
        } else if (state.exception != null) {
          return state.exception!.maybeWhen(
            orElse: () => UtilsStateWidget.other(
              message: "something_went_wrong".tr(context: context),
              onRetry: () {
                context.read<GetAllMarketsViewModel>().fetchMarkets();
              },
            ),
            network: () => UtilsStateWidget.network(onRetry: () {
              context.read<GetAllMarketsViewModel>().fetchMarkets();
            }),
            other: (message) => UtilsStateWidget.other(
              message: message,
              onRetry: () {
                context.read<GetAllMarketsViewModel>().fetchMarkets();
              },
            ),
          );
        } else if (state.isSuccess) {
          final categories = state.data!;
          return HomeCategoriesListWidget(categories: categories);
          // return Scaffold(
          //   appBar: AppBar(),
          //   body: NestedScrollView(
          //     headerSliverBuilder: (context, innerBoxIsScrolled) {
          //       return [
          //         SliverToBoxAdapter(
          //           child: SizeTransition(
          //             sizeFactor: scale,
          //             axisAlignment: -1.0,
          //             child: OffersSlider(
          //               offers: categories.offres ?? [],
          //             ),
          //           ),
          //         ),
          //         SliverPersistentHeader(
          //           pinned: true,
          //           delegate: _TabBarDelegate(
          //             TabBar(
          //               controller: tabController,
          //               isScrollable: true,
          //               tabAlignment: TabAlignment.start,
          //
          //               indicatorSize: TabBarIndicatorSize.label,
          //               indicatorWeight: 3,
          //               onTap: (value) => setState(() {
          //                 index = value;
          //               }),
          //               // unselectedLabelColor: Theme.of(context)
          //               //     .colorScheme
          //               //     .secondary
          //               //     .withOpacity(0.5),
          //               // labelColor: Theme.of(context).colorScheme.secondary,
          //               labelStyle: const TextStyle(
          //                 fontSize: 18,
          //                 fontFamily: 'Cairo',
          //                 fontWeight: FontWeight.w800,
          //               ),
          //               unselectedLabelStyle: const TextStyle(
          //                 fontSize: 16.5,
          //                 fontFamily: 'Cairo',
          //                 fontWeight: FontWeight.w500,
          //               ),
          //               tabs: categories.data
          //                   .map((e) => Tab(
          //                       child: FittedBox(
          //                           fit: BoxFit.scaleDown,
          //                           child: Text(e.name(context)))))
          //                   .toList(),
          //               // باقي الخصائص
          //             ),
          //           ),
          //         ),
          //       ];
          //     },
          //     body: Column(
          //       children: [
          //         Expanded(
          //           child: TabBarView(
          //             controller: tabController,
          //             children: categories.data.map((e) {
          //               return RefreshIndicator.adaptive(
          //                 onRefresh: () async {
          //                   context
          //                       .read<GetAllMarketsViewModel>()
          //                       .fetchMarkets();
          //                 },
          //                 child: ListView.separated(
          //                   separatorBuilder: (context, index) => Gap(10),
          //                   padding: kPadding,
          //                   itemCount: e.markets!.length,
          //                   itemBuilder: (context, index) {
          //                     return MarketItem(
          //                       market: e.markets![index],
          //                     );
          //                   },
          //                 ),
          //               );
          //             }).toList(),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // );
        }
        return SizedBox();
      },
    );
  }

  Widget _buildLoadingWidget() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            var itemHeight = context.height / 9;
            return Container(
              margin: const EdgeInsets.all(4),
              height: index == 0 ? 300 : itemHeight,
              width: double.infinity,
              color: Colors.grey,
            );
          }),
    );
  }
}
