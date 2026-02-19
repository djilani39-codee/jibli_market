import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:market/app/theme.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/loast.dart';
import 'package:market/data/local_data_source/cart_Utils.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app/application/cart_bloc/cart_bloc.dart';
import '../../../app/application/discount_bloc/discount_bloc.dart';
import '../../../app/application/location_bloc/location_bloc.dart';
import '../../../app/application/product_order_bloc/product_order_bloc.dart';
import '../../../app/locator.dart';
import '../../../app/theme/colors.dart';
import '../../../app/theme/text_styles.dart';
import '../../../models/category.dart';
import '../../../models/gift.dart';
import '../../../models/product.dart';
import '../../../presentation/market_details/product/product_screen.dart';
import '../quantity_button.dart';
import 'colors.dart';

class CategorySection extends StatefulWidget {
  const CategorySection({
    Key? key,
    required this.category,
    required this.serviceFee,
  }) : super(key: key);

  final Category category;
  final double serviceFee;

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> {
  // CartBloc get cartBloc => context.read<CartBloc>();

  // DiscountBloc get discountBloc =>
  //     context.read<DiscountBloc>()..add(OnCheckDiscount());

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      margin: const EdgeInsets.only(bottom: 16),
      color: scheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTileHeader(context),
          _buildFoodTileList(context),
        ],
      ),
    );
  }

  Widget _buildFoodTileList(BuildContext context) {
    return Column(
      children: List.generate(
        widget.category.foods.length,
        (index) {
          final food = widget.category.foods[index];
          bool isLastIndex = index == widget.category.foods.length - 1;
          return FoodTile(
            food: food,
            isLastIndex: isLastIndex,
            serviceFee: widget.serviceFee,
            // cartBloc: cartBloc,
            // discountBloc: discountBloc,
          );
        },
      ),
    );
  }

  Widget _buildSectionTileHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        _sectionTitle(context),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context) {
    return Row(
      children: [
        Text(
          widget.category.nam,
          style: TextStyles.title,
        )
      ],
    );
  }
}

class FoodTile extends StatelessWidget {
  const FoodTile({
    super.key,
    required this.isLastIndex,
    required this.food,
    required this.serviceFee,
    // required this.cartBloc,
    // required this.discountBloc,
  });

  final bool isLastIndex;
  final Offer food;

  // final CartBloc cartBloc;
  // final DiscountBloc discountBloc;
  final double? serviceFee;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductOrderBloc(food),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFoodImage(food.productImage!.thumb, context)
              // .ripple(() {
              // showModalBottomSheet(
              //     shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(10)),
              //     context: context,
              //     builder: (_) {
              //       return BlocProvider(
              //         create: (context) => ProductOrderBloc(food),
              //         child: ProductScreen(
              //           product: food,
              //           serviceFee: serviceFee,
              //         ),
              //       );
              //     });
              // })
              ,
              const SizedBox(width: 10),
              Flexible(
                child: SizedBox(
                  width: context.width - (context.width / 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width:
                            (context.width - (context.width / 12) - 60) / 2.5,
                        height: (context.height / 12) - 10,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.fitWidth,
                                child: Text(
                                  food.localizedName,
                                  style: TextStyles.header.copyWith(
                                    fontWeight: FontWeight.w400,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            Text(
                              food.localizedDescription,
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style:
                                  TextStyles.body.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      ListenableBuilder(
                        listenable: sl<Box>()
                            .listenable(keys: [LocaleDataKeys.cart.name]),
                        builder: (context, child) {
                          return SizedBox(
                            width:
                                (context.width - (context.width / 12) - 50) / 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                food.discountPrice != null
                                    ? RichText(
                                        text: TextSpan(children: [
                                        TextSpan(
                                          text:
                                              '${(food.discountPrice! * (sl<CartUtils>().getProduct(food)?.quantity ?? 0)).toInt()} دج  ',
                                          style: TextStyles.body.copyWith(
                                            color: scheme.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                              ' ${(food.price * (sl<CartUtils>().getProduct(food)?.quantity ?? 0)).toInt()} دج ',
                                          style: TextStyles.body.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .secondary,
                                            fontSize: 16.5,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                      ]))
                                    : Text(
                                        "${(food.price * (sl<CartUtils>().getProduct(food)?.quantity ?? 0)).toInt()} دج ",
                                        style: TextStyles.body.copyWith(
                                          color: lightAccentColor,
                                          fontSize: 16.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                sl<CartUtils>().isProductInCart(food)
                                    ? _buildPriceAndQuantitySection(
                                        sl<CartUtils>()
                                                .getProduct(food)
                                                ?.quantity ??
                                            0,
                                        sl<CartUtils>()
                                                .getProduct(food)
                                                ?.price ??
                                            0,
                                        food,
                                        context)
                                    : Center(
                                        child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              side: BorderSide(
                                                color: AppTheme.secondaryColor,
                                              ),
                                            ),
                                            onPressed: () {
                                              if (!food.deliverable) {
                                                if (LocationBloc
                                                    .market.isOpenNow) {
                                                  sl<CartUtils>().addProduct(
                                                    options: [],
                                                    product: food,
                                                    quantity: 1,
                                                  );
                                                } else {
                                                  showErrorLongToast(
                                                      message:
                                                          "closed_market".tr());
                                                }
                                              } else {
                                                showErrorLongToast(
                                                    message:
                                                        "product_not_available"
                                                            .tr());
                                              }
                                            },
                                            child: Text('add_to_cart'.tr())),
                                      )
                              ],
                            ),
                          );
                        },
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
          !isLastIndex
              ? const Divider(height: 16.0)
              : const SizedBox(height: 50.0)
        ],
      ),
    );

    // ).ripple(() {
    //   Navigator.pushNamed(context, ProductScreen.route, arguments: food);
    // });
  }

  Widget _buildFoodImage(String url, BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: CachedNetworkImage(
        imageUrl: url,
        height: (context.height / 12) - 10,
        width: (context.height / 12) - 10,
        fit: BoxFit.cover,
        fadeInCurve: Curves.easeIn,
        errorWidget: (context, url, error) => Container(
          height: context.height / 12,
          width: context.height / 12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey.shade200,
          ),
        ),
        placeholder: (context, _) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: context.height / 12,
              width: context.height / 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade200,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPriceAndQuantitySection(
    double quantity,
    double price,
    Offer product,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IncreaseButton(
            onPressed: () {
              sl<CartUtils>().increaseQuantity(product);
            },
          ),
          const SizedBox(width: 10),
          Text(
            (quantity.toInt()).toString(),
            style: TextStyles.title.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 10),
          DecreaseButton(
            onPressed: () {
              sl<CartUtils>().decreaseQuantity(product);
            },
          ),
          // quantityButton(
          //   () {
          //     sl<CartUtils>().decreaseQuantity(product);
          //     // if (quantity > 1) {
          //     //   context
          //     //       .read<ProductOrderBloc>()
          //     //       .add(OnQuantityChanged(quantity - 1));
          //     //   if (cartBloc.isProductInCart(product)) {
          //     //     cartBloc.add(OnCartUpdated(
          //     //       product: product,
          //     //       quantity: quantity - 1,
          //     //       options: cartBloc.productOrder(product).options,
          //     //       reward: discountBloc.state.reward ?? const Reward(),
          //     //     ));
          //     //   }
          //     // } else {
          //     //   cartBloc.add(OnProductOrderRemoveRequested(
          //     //       product: product,
          //     //       reward: discountBloc.state.reward ?? const Reward()));
          //     // }
          //   },
          //   Icon(
          //     Icons.remove,
          //     color: scheme.primary,
          //   ),
          // ),
        ],
      ),
    );
  }
}

class DecreaseButton extends StatelessWidget {
  const DecreaseButton({
    super.key,
    this.onPressed,
  });

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: AppTheme.secondaryColor,
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.zero,
        side: BorderSide(color: AppTheme.secondaryColor, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.r),
        ),
      ),
      onPressed: onPressed,
      icon: Icon(Icons.remove),
    );
  }
}

class IncreaseButton extends StatelessWidget {
  const IncreaseButton({
    super.key,
    this.onPressed,
  });

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: AppTheme.secondaryColor,
        foregroundColor: Colors.white,
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.r),
        ),
      ),
      onPressed: onPressed,
      icon: Icon(Icons.add),
    );
  }
}
