import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:iconly/iconly.dart';
import 'package:market/app/application/cart_bloc/cart_bloc.dart';
import 'package:market/app/application/discount_bloc/discount_bloc.dart';
import 'package:market/app/application/product_order_bloc/product_order_bloc.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/loast.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/ui/animated_sticky_header/ficon_button.dart';
import '../../../../utils/ui/quantity_button.dart';
import '../../../app/application/location_bloc/location_bloc.dart';
import '../../../app/locator.dart';
import '../../../app/router.dart';
import '../../../app/theme/text_styles.dart';
import '../../../data/local_data_source/cart_Utils.dart';
import '../../../data/local_data_source/locale_data_keys.dart';
import '../../../models/gift.dart';
import '../../../models/option.dart';
import '../../../models/product.dart';
import '../../cart/cart_screen.dart';

class ProductScreen extends StatefulHookWidget {
  final Offer product;
  final double? serviceFee;
  final String marketID;

  const ProductScreen({
    super.key,
    required this.product,
    required this.serviceFee,
    required this.marketID,
  });

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        actions: [
          FIconButton(
            size: 30,
            onPressed: () => context.pushNamed(Routes.cart.name,
                extra: CartScreenArgs(
                    marketID: widget.marketID, serviceFee: widget.serviceFee)),
            icon: ListenableBuilder(
              listenable:
                  sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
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
            backgroundColor: Colors.white,
          ),
        ],
        title: Text(widget.product.localizedName ?? ""),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDescriptionSection(widget.product.localizedDescription),
              _buildOptionsSection(widget.product.options),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: _buildCartButton(widget.product),
      ),
    );
  }

  Widget _buildDescriptionSection(String description) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListTile(
        title: Text(
          'ingredients'.tr(),
          style: TextStyles.title,
        ),
        subtitle: Text(description),
      ),
    );
  }

  Widget _buildOptionsSection(List<Option> options) {
    if (options.isEmpty) {
      return const SizedBox();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListTile(
          title: Text('options'.tr(), style: TextStyles.title),
          subtitle: ListenableBuilder(
              listenable:
                  sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
              builder: (context, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: options.map((e) => _buildOptionItem(e)).toList(),
                );
              })),
    );
  }

  Widget _buildOptionItem(Option option) {
    bool selected = sl<CartUtils>().isOptionInCart(
      product: widget.product,
      option: option,
    );
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Checkbox(
                  value: selected,
                  onChanged: (value) {
                    if (sl<CartUtils>().isProductInCart(widget.product)) {
                      sl<CartUtils>().toggleOption(
                        product: widget.product,
                        option: option,
                      );
                    } else {
                      showErrorToast("please_add_product_first_in_cart".tr());
                    }
                  }),
              Text(
                option.name,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.black),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: selected ? scheme.primary : scheme.background),
            child: Text(
              '${sl<CartUtils>().optionPrice(option, widget.product)} دج ',
              style: TextStyle(
                color: selected ? Colors.white : scheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartButton(Offer product) {
    return SizedBox();
    // return !product.deliverable!
    //     ? LocationBloc.market.isOpenNow
    //         ? BlocBuilder<CartBloc, CartState>(
    //             builder: (context, cartState) {
    //               var productInCart = cartBloc.isProductInCart(product);
    //               return productInCart
    //                   ? SafeArea(
    //                       child: ElevatedButton(
    //                         style: ElevatedButton.styleFrom(elevation: 0),
    //                         onPressed: () {
    //                           Navigator.pop(context);
    //                         },
    //                         child: Text('submit'.tr()),
    //                       ),
    //                     )
    //                   : SafeArea(
    //                       child: MButton(
    //                         activated: LocationBloc.market.isOpenNow,
    //                         leading: const Icon(IconlyBroken.plus),
    //                         onTap: () {
    //                           Navigator.pop(context);
    //                           addProductToCart(productOrderState, product);
    //                         },
    //                         text:
    //                             '${'add_to_cart'.tr()}( ${(productOrderState.price + productOrderState.optionsPrice).toInt() * productOrderState.quantity.toInt()}دج )',
    //                       ),
    //                     );
    //             },
    //           )
    //         : Padding(
    //             padding: const EdgeInsets.all(10.0),
    //             child: Text(
    //               'closed_market'.tr(),
    //               textAlign: TextAlign.center,
    //             ),
    //           )
    //     : Padding(
    //         padding: const EdgeInsets.all(10.0),
    //         child: Text(
    //           'product_not_available'.tr(),
    //           textAlign: TextAlign.center,
    //         ),
    //       )
    ;
  }

  void addProductToCart(ProductOrderState state, Offer product,
      [String? onRedirectTo]) {
    // cartBloc.add(OnProductOrderAddRequested(
    //   price: state.price,
    //   quantity: state.quantity,
    //   options: state.options,
    //   product: product,
    //   reward: discountBloc.state.reward ?? const Reward(),
    // ));
    // if (onRedirectTo != null) {
    //   Navigator.pushNamed(context, onRedirectTo);
    // }
  }
}
