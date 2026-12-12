import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/ui/mbutton.dart';
import '../../../app/application/market_categories_bloc/market_category_bloc.dart';
import '../../../models/market.dart';
import '../../../models/delivery_company.dart';
import '../../../models/market_category.dart';
import '../../delivery_companies/delivery_companies_view.dart';
import '../../../models/media.dart';
import '../../../models/product.dart';
import '../../offers/offers_list.dart';
import '../view_models/get_markets_view_model.dart';
import '../widgets/market_tile.dart';

class HomeCategoriesListWidget extends StatefulWidget {
  final ResponseMarketCategory categories;

  const HomeCategoriesListWidget({super.key, required this.categories});

  @override
  State<HomeCategoriesListWidget> createState() =>
      _HomeCategoriesListWidgetState();
}

class _HomeCategoriesListWidgetState extends State<HomeCategoriesListWidget>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: widget.categories.data.length,
      vsync: this,
    );

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scale = Tween<double>(begin: 1, end: 0).animate(_animationController);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final categories = widget.categories;

    return Scaffold(
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: SizeTransition(
                sizeFactor: _scale,
                axisAlignment: -1.0,
                child: OffersSlider(
                  offers: categories.offres ?? [],
                ),
              ),
            ),
            if (DeliveryCompanies.current.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const DeliveryCompaniesView(),
                        ),
                      );
                      if (mounted) setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.delivery_dining, color: Colors.white),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              DeliveryCompanies.selected == null
                                  ? 'Ï┤Ï▒┘âÏºÏ¬ Ïº┘äÏ¬┘êÏÁ┘è┘ä'
                                  : 'Ïº┘äÏ¬┘êÏÁ┘è┘ä Ï╣Ï¿Ï▒: ${DeliveryCompanies.selected!.name}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  indicatorColor: Theme.of(context).primaryColor,
                  tabAlignment: TabAlignment.start,

                  // tabAlignment: TabAlignment.start,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorWeight: 3,
                  unselectedLabelStyle: Theme.of(context)
                      .tabBarTheme
                      .unselectedLabelStyle
                      ?.copyWith(fontSize: 16.5.sp),
                  labelStyle: Theme.of(context)
                      .tabBarTheme
                      .labelStyle
                      ?.copyWith(fontSize: 16.5.sp),
                  tabs: categories.data
                      .map((e) => Tab(child: Text(e.name(context))))
                      .toList(),
                ),
              ),
            ),
          ],
          body: Column(
            children: [
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: categories.data.map((e) {
                    return RefreshIndicator.adaptive(
                      onRefresh: () async {
                        context.read<GetAllMarketsViewModel>().fetchMarkets();
                      },
                      child: ListView.separated(
                        separatorBuilder: (context, index) => Gap(10),
                        padding: kPadding.copyWith(top: 10, bottom: 50),
                        itemCount: e.markets?.length ?? 0,
                        itemBuilder: (context, index) {
                          return MarketItem(
                            market: e.markets![index],
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _TabBarDelegate(this.tabBar);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      color: scheme.onPrimary,
      child: tabBar,
    );
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}
