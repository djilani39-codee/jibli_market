import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/offer_bloc/offer_bloc.dart';
import 'package:market/app/presentation/home/tabs/markets/offers/offers_list.dart';
import 'package:market/config/theme/extension.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../utils/ui/mbutton.dart';
import '../../../../application/market_categories_bloc/market_category_bloc.dart';
import '../../../../infrastructure/models/market_category.dart';
import 'market_tile.dart';

int index = 0;

class MarketsTab extends HookWidget {
  const MarketsTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AnimationController controller =
        useAnimationController(duration: const Duration(milliseconds: 350));

    Animation<double> scale =
        Tween<double>(begin: 1, end: 0).animate(controller);

    return BlocBuilder<MarketCategoryBloc, MarketCategoryState>(
      builder: (context, state) {
        if (state.status == MarketCategoryStatus.loading) {
          return _buildLoadingWidget();
        } else if (state.status == MarketCategoryStatus.error) {
          return _buildErrorWidget(context, state.errorMessage);
        } else {
          return _buildCategoriesList(
            state.categories,
            scale,
            controller,
          );
        }
      },
    );
  }

  Widget _buildCategoriesList(
    ResponseMarketCategory categories,
    Animation<double> scale,
    AnimationController animationController,
  ) {
    return Column(
      children: [
        SizeTransition(
          sizeFactor: scale,
          child: OffersSlider(
            offers: categories.offres ?? [],
          ),
        ),
        Flexible(
          child: CategoriesList(
            categories: categories.data,
            animationController: animationController,
          ),
        ),
      ],
    );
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

class CategoriesList extends StatefulWidget {
  const CategoriesList(
      {Key? key, required this.categories, required this.animationController})
      : super(key: key);
  final List<MarketCategory> categories;
  final AnimationController animationController;

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList>
    with SingleTickerProviderStateMixin {
  late TabController _tabBarController;

  @override
  void initState() {
    _tabBarController =
        TabController(length: widget.categories.length, vsync: this)
          ..addListener(() {
            setState(() {
              index = _tabBarController.index;
            });
          });
    super.initState();
  }

  @override
  void dispose() {
    _tabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: widget.categories.length,
        child: Scaffold(
          appBar: AppBar(
            flexibleSpace: TabBar(
              indicatorColor: Theme.of(context).primaryColor,
              tabAlignment: TabAlignment.start,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 3,
              onTap: (value) => setState(() {
                index = value;
              }),
              controller: _tabBarController,
              isScrollable: true,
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
              tabs: widget.categories
                  .map((e) => Tab(
                        child: Text(
                          e.name(context),
                        ),
                      ))
                  .toList(),
            ),
          ),
          body: TabBarView(
              controller: _tabBarController,
              children: widget.categories
                  .map((e) => NotificationListener<ScrollUpdateNotification>(
                        onNotification: (notification) {
                          if (notification.scrollDelta != null &&
                              notification.scrollDelta! > 0 &&
                              !widget.animationController.isAnimating) {
                            widget.animationController.forward();
                          }

                          if (notification.scrollDelta != null &&
                              notification.scrollDelta! < 0 &&
                              !widget.animationController.isAnimating &&
                              notification.metrics.atEdge &&
                              e.markets!.length >= 5 &&
                              notification.metrics.pixels == 0) {
                            widget.animationController.reverse();
                          }

                          return true;
                        },
                        child: RefreshIndicator.adaptive(
                          onRefresh: () async {
                            context
                                .read<MarketCategoryBloc>()
                                .add(GetCategoriesList());
                          },
                          child: ListView.builder(
                              itemCount: e.markets!.length,
                              itemBuilder: (context, index) {
                                var market = e.markets![index];
                                return MarketTile(
                                  market: market,
                                  itemSize: Size(
                                    context.width,
                                    context.height / 9,
                                  ),
                                );
                              }),
                        ),
                      ))
                  .toList()),
        ));
  }
}
