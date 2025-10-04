import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/presentation/home/tabs/markets/offers/offers_list.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../utils/ui/mbutton.dart';
import '../../../../application/market_categories_bloc/market_category_bloc.dart';
import '../../../../infrastructure/models/market_category.dart';
import 'market_tile.dart';

int index = 0;

class MarketsTab extends StatefulHookWidget {
  const MarketsTab({Key? key}) : super(key: key);

  @override
  State<MarketsTab> createState() => _MarketsTabState();
}

class _MarketsTabState extends State<MarketsTab> {
  @override
  Widget build(BuildContext context) {
    AnimationController controller =
        useAnimationController(duration: const Duration(milliseconds: 350));
    final tabController = useTabController(initialLength: 2);
    Animation<double> scale =
        Tween<double>(begin: 1, end: 1).animate(controller);

    return BlocBuilder<MarketCategoryBloc, MarketCategoryState>(
      builder: (context, state) {
        if (state.status == MarketCategoryStatus.loading) {
          return _buildLoadingWidget();
        } else if (state.status == MarketCategoryStatus.error) {
          return _buildErrorWidget(context, state.errorMessage);
        } else {
          return CategoriesList(
            categories: state.categories,
          );
        }
      },
    );
  }

  Widget _buildCategoriesList(
      ResponseMarketCategory categories,
      Animation<double> scale,
      AnimationController animationController,
      TabController tabController) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: SizeTransition(
              sizeFactor: scale,
              axisAlignment: -1.0,
              child: OffersSlider(
                offers: categories.offres ?? [],
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              TabBar(
                controller: tabController,
                isScrollable: true,
                indicatorColor: Theme.of(context).primaryColor,
                // شضم
                // tabAlignment: TabAlignment.start,

                indicatorSize: TabBarIndicatorSize.label,
                indicatorWeight: 3,
                onTap: (value) => setState(() {
                  index = value;
                }),
                unselectedLabelColor:
                    Theme.of(context).colorScheme.secondary.withOpacity(0.5),
                labelColor: Theme.of(context).colorScheme.secondary,
                labelStyle: const TextStyle(
                  fontSize: 18,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w800,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 16.5,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w500,
                ),
                tabs: categories.data
                    .map((e) => Tab(child: Text(e.name(context))))
                    .toList(),
                // باقي الخصائص
              ),
            ),
          ),
        ];
      },
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: categories.data.map((e) {
                return RefreshIndicator.adaptive(
                  onRefresh: () async {
                    context.read<MarketCategoryBloc>().add(GetCategoriesList());
                    // context.read<MarketCategoryBloc>().add(GetCategoriesList());
                  },
                  child: ListView.builder(
                    itemCount: e.markets!.length,
                    itemBuilder: (context, index) {
                      return MarketTile(
                        market: e.markets![index],
                        itemSize: Size(
                          context.width,
                          context.height / 9,
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(
            height: 80,
          ),
        ],
      ),
    );

    //   Column(
    //   children: [
    //
    //     SizeTransition(
    //       sizeFactor: scale,
    //       // axisAlignment: -1.0,
    //       child: OffersSlider(
    //         offers: categories.offres ?? [],
    //       ),
    //     ),
    //     Flexible(
    //       child: CategoriesList(
    //         categories: categories,
    //         animationController: animationController,
    //       ),
    //     ),
    //   ],
    // );
  }

  Widget _buildErrorWidget(BuildContext context, String? message) {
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
            message ?? 'connection_error'.tr(),
            textAlign: TextAlign.center,
          ),
          if (message == null)
            MButton(
              onTap: () {
                context.read<MarketCategoryBloc>().add(GetCategoriesList());
                context.read<OfferBloc>().add(GetAllOffers());
              },
              text: 'refresh'.tr(),
            ),
        ],
      ),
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

// class _TabBarDelegate extends SliverPersistentHeaderDelegate {
//   final TabBar tabBar;
//
//   _TabBarDelegate(this.tabBar);
//
//   @override
//   double get minExtent => tabBar.preferredSize.height;
//
//   @override
//   double get maxExtent => tabBar.preferredSize.height;
//
//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return Container(
//       color: scheme.onPrimary,
//       child: tabBar,
//     );
//   }
//
//   @override
//   bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
//       false;
// }

// class CategoriesList extends StatefulWidget {
//   const CategoriesList(
//       {Key? key, required this.categories, required this.animationController})
//       : super(key: key);
//   final ResponseMarketCategory categories;
//   final AnimationController animationController;
//
//   @override
//   State<CategoriesList> createState() => _CategoriesListState();
// }
//
// class _CategoriesListState extends State<CategoriesList>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabBarController;
//
//   @override
//   void initState() {
//     _tabBarController =
//         TabController(length: widget.categories.data.length, vsync: this)
//           ..addListener(() {
//             setState(() {
//               index = _tabBarController.index;
//             });
//           });
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     _tabBarController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//         length: widget.categories.data.length,
//         child: Scaffold(
//           appBar: AppBar(
//             flexibleSpace: TabBar(
//               indicatorColor: Theme.of(context).primaryColor,
//               tabAlignment: TabAlignment.start,
//               indicatorSize: TabBarIndicatorSize.label,
//               indicatorWeight: 3,
//               onTap: (value) => setState(() {
//                 index = value;
//               }),
//               controller: _tabBarController,
//               isScrollable: true,
//               unselectedLabelColor:
//                   Theme.of(context).colorScheme.secondary.withOpacity(0.5),
//               labelColor: Theme.of(context).colorScheme.secondary,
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
//               tabs: widget.categories.data
//                   .map((e) => Tab(
//                         child: Text(
//                           e.name(context),
//                         ),
//                       ))
//                   .toList(),
//             ),
//           ),
//           body: TabBarView(
//               controller: _tabBarController,
//               children: widget.categories.data
//                   .map((e) => NotificationListener<ScrollUpdateNotification>(
//                         onNotification: (notification) {
//                           onNotification:
//                           (notification) {
//                             final isScrollingDown =
//                                 notification.scrollDelta != null &&
//                                     notification.scrollDelta! > 0;
//                             final isScrollingUp =
//                                 notification.scrollDelta != null &&
//                                     notification.scrollDelta! < 0;
//
//                             if (!widget.animationController.isAnimating) {
//                               if (isScrollingDown &&
//                                   widget.animationController.status !=
//                                       AnimationStatus.dismissed) {
//                                 widget.animationController.reverse(); // يخفي
//                               } else if (isScrollingUp &&
//                                   widget.animationController.status !=
//                                       AnimationStatus.completed) {
//                                 widget.animationController.forward(); // يظهر
//                               }
//                             }
//
//                             return false;
//                           };
//
//                           return false;
//                         },
//                         child: RefreshIndicator.adaptive(
//                           onRefresh: () async {
//                             context
//                                 .read<MarketCategoryBloc>()
//                                 .add(GetCategoriesList());
//                           },
//                           child: ListView.builder(
//                               // physics: NeverScrollableScrollPhysics(),
//                               itemCount: e.markets!.length,
//                               itemBuilder: (context, index) {
//                                 var market = e.markets![index];
//                                 return MarketTile(
//                                   market: market,
//                                   itemSize: Size(
//                                     context.width,
//                                     context.height / 9,
//                                   ),
//                                 );
//                               }),
//                         ),
//                       ))
//                   .toList()),
//         ));
//   }
// }
class CategoriesList extends StatefulWidget {
  final ResponseMarketCategory categories;

  const CategoriesList({super.key, required this.categories});

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList>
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
    )..addListener(() {
        setState(() {
          index = _tabController.index;
        });
      });
    ;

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
      body: NestedScrollView(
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
                unselectedLabelColor:
                    Theme.of(context).colorScheme.secondary.withOpacity(0.5),
                labelColor: Theme.of(context).colorScheme.secondary,
                labelStyle: const TextStyle(
                  fontSize: 18,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w800,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 16.5,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w500,
                ),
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
                      context
                          .read<MarketCategoryBloc>()
                          .add(GetCategoriesList());
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.only(top: 10, bottom: 100),
                      itemCount: e.markets?.length ?? 0,
                      itemBuilder: (context, index) {
                        return MarketTile(
                          market: e.markets![index],
                          itemSize: Size(
                            context.width,
                            context.height / 9,
                          ),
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
