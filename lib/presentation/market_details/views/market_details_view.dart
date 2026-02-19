import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/app/application/category_bloc/category_bloc.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:market/utils/ui/simple_page.dart';
import 'package:shimmer/shimmer.dart';

import '../../../models/category.dart';
import '../../../models/market.dart';
import '../view_models/get_market_details_view_model.dart';
import '../widgets/categories_list.dart';

class MarketDetailsView extends StatefulWidget {
  static const route = '/CategoriesScreen';
  final Market market;

  const MarketDetailsView({
    super.key,
    required this.market,
  });

  @override
  State<MarketDetailsView> createState() => _MarketDetailsViewState();
}

class _MarketDetailsViewState extends State<MarketDetailsView> {
  // CategoryBloc get categoryBloc => context.read<CategoryBloc>();
  //
  // CartBloc get cartBloc => context.read<CartBloc>();

  @override
  void initState() {
    // categoryBloc.add(OnFetchCategoriesRequested(widget.market));
    // cartBloc.add(OnInitializeCart());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetMarketDetailsViewModel()..fetchMarket(id: widget.market.id),
      child: BlocBuilder<GetMarketDetailsViewModel, BaseState<List<Category>>>(
        builder: (context, state) {
          if (state.isLoading) {
            return _buildLoadingWidget(context);
          }
          if (state.exception != null) {
            return _buildErrorWidget(context);
          }
          if (state.data != null) {
            if (state.data!.isEmpty) {
              return _buildEmptyWidget(context);
            }
            return CategoriesList(
              market: widget.market,
              categories: state.data!,
            );
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget _buildEmptyWidget(BuildContext context) {
    return SimplePage(
      title: widget.market.marketName(context),
      [
        Lottie.asset(
          'assets/lottie/empty-box.json',
          repeat: false,
          width: context.width / 2,
          fit: BoxFit.cover,
        ),
        Text('new_restaurant'.tr()),
      ],
    );
  }

  Widget _buildErrorWidget(BuildContext context) {
    return SimplePage(title: widget.market.marketName(context), [
      Lottie.asset('assets/lottie/error.json', width: context.width / 2),
      Text('connection_error'.tr(), textAlign: TextAlign.center),
      const SizedBox(height: 20),
      MButton(
          onTap: () {},
          // categoryBloc.add(OnFetchCategoriesRequested(widget.market)),
          text: 'refresh'.tr()),
    ]);
  }

  Widget _buildLoadingWidget(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                color: Colors.grey,
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 50,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.all(5),
                        height: 50,
                        width: 100,
                        color: Colors.grey,
                      );
                    }),
              ),
              Expanded(
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(top: 10),
                        height: 150,
                        width: double.infinity,
                        color: Colors.grey,
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
