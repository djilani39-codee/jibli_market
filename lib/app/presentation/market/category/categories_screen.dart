import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/app/application/category_bloc/category_bloc.dart';
import 'package:market/app/infrastructure/models/market.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:market/utils/ui/simple_page.dart';
import 'package:shimmer/shimmer.dart';

import 'categories_list.dart';

class CategoriesScreen extends StatefulWidget {
  static const route = '/CategoriesScreen';
  final Market market;

  const CategoriesScreen({
    Key? key,
    required this.market,
  }) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  CategoryBloc get categoryBloc => context.read<CategoryBloc>();

  CartBloc get cartBloc => context.read<CartBloc>();

  @override
  void initState() {
    categoryBloc.add(OnFetchCategoriesRequested(widget.market));
    cartBloc.add(OnInitializeCart());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryBloc, CategoryState>(
      builder: (context, state) {
        if (state.state == CategoryStates.loaded) {
          if (state.categories.isEmpty) {
            return _buildEmptyWidget(context);
          } else {
            return CategoriesList(
              market: widget.market,
              categories: state.categories,
            );
          }
        } else if (state.state == CategoryStates.loading) {
          return _buildLoadingWidget(context);
        } else {
          return _buildErrorWidget(context);
        }
      },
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
          onTap: () =>
              categoryBloc.add(OnFetchCategoriesRequested(widget.market)),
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
