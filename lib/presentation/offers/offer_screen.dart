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
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../utils/ui/animated_sticky_header/ficon_button.dart';
import '../../../../../../utils/ui/quantity_button.dart';
import '../../../../../app/router.dart';
import '../../../../../app/theme/text_styles.dart';
import '../../../../../models/gift.dart';
import '../../../../../models/market.dart';
import '../../../../../models/option.dart';
import '../../../../../models/product.dart';
import '../../app/locator.dart';
import '../../data/local_data_source/cart_Utils.dart';
import '../../data/local_data_source/locale_data_keys.dart';
import '../../utils/ui/animated_sticky_header/category_section.dart';
import '../cart/cart_screen.dart';

class OfferScreen extends StatefulHookWidget {
  static const route = '/OfferScreen';
  final Offer product;
  final Market market;

  const OfferScreen({
    Key? key,
    required this.product,
    required this.market,
  }) : super(key: key);

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  // CartBloc get cartBloc => context.read<CartBloc>();

  ProductOrderBloc get productOrderBloc => context.read<ProductOrderBloc>();

  DiscountBloc get discountBloc => context.read<DiscountBloc>();

  @override
  void initState() {
    // if (cartBloc.isProductInCart(widget.product)) {
    // //   final productOrder = cartBloc.productOrder(widget.product);
    // //   productOrderBloc.add(OnProductOrderUpdated(
    // //       quantity: (productOrder.quantity ?? 1),
    // //       options: productOrder.options ?? [],
    // //       price: widget.product.discountPrice!,
    // //       product: widget.product));
    // // }
    // // discountBloc.add(OnCheckDiscount());
    if (!sl<CartUtils>().isProductInCart(widget.product)) {
      sl<CartUtils>()
          .addProduct(product: widget.product, quantity: 1, options: []);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductOrderBloc, ProductOrderState>(
      builder: (_, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: true,
            actions: [
              FIconButton(
                size: 30,
                onPressed: () => context.pushNamed(Routes.cart.name,
                    extra: CartScreenArgs(
                        marketID: widget.market.id,
                        serviceFee: widget.market.serviceFee)),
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
              )
              // FIconButton(
              //   size: 30,
              //   onPressed: () => context.pushNamed(Routes.cart.name,
              //       extra: widget.market.serviceFee),
              //   // Navigator.pushNamed(context, CartScreen.route,
              //   // arguments: widget.market.serviceFee),
              //   icon: BlocBuilder<CartBloc, CartState>(
              //     builder: (context, state) {
              //       return Stack(
              //         alignment: Alignment.center,
              //         children: [
              //           Padding(
              //             padding: const EdgeInsets.only(top: 5.0),
              //             child: Text(
              //               state.products.length.toString(),
              //               style: TextStyles.caption.copyWith(
              //                 fontWeight: FontWeight.w700,
              //                 color: Theme.of(context).primaryColor,
              //               ),
              //             ),
              //           ),
              //           const Icon(IconlyLight.bag_2),
              //         ],
              //       );
              //     },
              //   ),
              //   backgroundColor: Colors.white,
              // ),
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
                  _buildFoodImageSection(widget.product.productImage!.url!),
                  ValueListenableBuilder(
                      valueListenable: sl<Box>()
                          .listenable(keys: [LocaleDataKeys.cart.name]),
                      builder: (context, value, child) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IncreaseButton(
                                    onPressed: () {
                                      sl<CartUtils>()
                                          .increaseQuantity(widget.product);
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    sl<CartUtils>()
                                            .getProduct(widget.product)
                                            ?.quantity
                                            .toInt()
                                            .toString() ??
                                        "0",
                                    style: TextStyles.title
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(width: 10),
                                  DecreaseButton(
                                    onPressed: () {
                                      if ((sl<CartUtils>()
                                                  .getProduct(widget.product)
                                                  ?.quantity
                                                  .toInt() ??
                                              0) <=
                                          1) {
                                        context.pop();
                                        return;
                                      }
                                      sl<CartUtils>()
                                          .decreaseQuantity(widget.product);
                                    },
                                  ),
                                ],
                              ),
                              RichText(
                                softWrap: true,
                                text: TextSpan(children: [
                                  TextSpan(
                                      text:
                                          '${(widget.product.price!.toInt() * (sl<CartUtils>().getProduct(widget.product)?.quantity ?? 0))} دج ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            color: Colors.grey,
                                          )),
                                  const TextSpan(text: '   '),
                                  TextSpan(
                                      text:
                                          '${((widget.product.discountPrice?.toInt() ?? 0) * (sl<CartUtils>().getProduct(widget.product)?.quantity ?? 0)).toString()} دج ',
                                      style:
                                          Theme.of(context).textTheme.bodyLarge)
                                ]),
                              )
                            ],
                          ),
                        );
                      }),
                  // _buildPriceAndQuantitySection(state.quantity, state.price),
                  _buildDescriptionSection(widget.product.localizedDescription),
                  _buildOptionsSection(widget.product.options!, state.quantity),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: SafeArea(
              child: _buildCartButton(
                widget.product,
                state,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPriceAndQuantitySection(double quantity, double price) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              quantityButton(
                () {
                  // productOrderBloc.add(OnQuantityChanged(quantity + 1));
                  sl<CartUtils>().increaseQuantity(widget.product);
                  // if (cartBloc.isProductInCart(widget.product)) {
                  //   cartBloc.add(OnCartUpdated(
                  //     product: widget.product,
                  //     quantity: quantity + 1,
                  //     options: cartBloc.productOrder(widget.product).options,
                  //     reward: discountBloc.state.reward ?? const Reward(),
                  //   ));
                  // }
                },
                Icon(
                  Icons.add,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                (quantity.toInt()).toString(),
                style: TextStyles.title.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 10),
              quantityButton(
                () {
                  if (quantity > 1) {
                    // productOrderBloc.add(OnQuantityChanged(quantity - 1));
                    // if (cartBloc.isProductInCart(widget.product)) {
                    //   cartBloc.add(OnCartUpdated(
                    //     product: widget.product,
                    //     quantity: quantity - 1,
                    //     options: cartBloc.productOrder(widget.product).options,
                    //     reward: discountBloc.state.reward ?? const Reward(),
                    //   ));
                    // }
                  }
                },
                Icon(
                  Icons.remove,
                  color: scheme.primary,
                ),
              ),
            ],
          ),
          RichText(
            softWrap: true,
            text: TextSpan(children: [
              TextSpan(
                  text:
                      '${(widget.product.price!.toInt() * quantity.toInt()).toString()} دج ',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      )),
              const TextSpan(text: '   '),
              TextSpan(
                  text:
                      '${((widget.product.discountPrice?.toInt() ?? 0) * quantity.toInt()).toString()} دج ',
                  style: Theme.of(context).textTheme.bodyLarge)
            ]),
          )
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(String description) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: description.length > 8
          ? ListTile(
              title: Text(
                'ingredients'.tr(),
                style: TextStyles.title,
              ),
              // subtitle: Text(
              //   Offer.descriptionString(widget.product, context),
              // ),
            )
          : const SizedBox(),
    );
  }

  Widget _buildFoodImageSection(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        width: context.width - 20,
        placeholder: (context, _) {
          return Shimmer.fromColors(
            highlightColor: Colors.grey.shade100,
            baseColor: Colors.grey.shade300,
            child: Container(
              height: context.width / 1.5,
              width: context.width - 20,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }

  Widget _buildOptionsSection(List<Option> options, double quantity) {
    if (options.isEmpty) {
      return const SizedBox();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListTile(
          title: Text('options'.tr(), style: TextStyles.title),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: options
                .map((e) =>
                    _buildOptionItem(e, productOrderBloc.isOptionSelected(e)))
                .toList(),
          )),
    );
  }

  Widget _buildOptionItem(Option option, bool selected) {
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
                    if (!selected) {
                      // productOrderBloc.add(OnOptionAdded(option));
                      // productOrderBloc.state.options.add(option);
                      // if (cartBloc.isProductInCart(widget.product)) {
                      //   cartBloc.add(OnCartUpdated(
                      //     quantity: productOrderBloc.state.quantity,
                      //     options: productOrderBloc.state.options,
                      //     product: widget.product,
                      //     reward: discountBloc.state.reward ?? const Reward(),
                      //   ));
                      // }
                    } else {
                      // productOrderBloc.add(OnOptionRemoved(option));
                      // if (cartBloc.isProductInCart(widget.product)) {
                      //   cartBloc.add(OnCartUpdated(
                      //     quantity: productOrderBloc.state.quantity,
                      //     options: productOrderBloc.state.options,
                      //     product: widget.product,
                      //     reward: discountBloc.state.reward ?? const Reward(),
                      //   ));
                      // }
                    }
                  }),
              Text(
                option.name,
                overflow: TextOverflow.ellipsis,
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
              '${option.price!.toInt() * productOrderBloc.state.quantity.toInt()} دج ',
              style: TextStyle(
                color: selected ? Colors.white : scheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartButton(Offer product, ProductOrderState productOrderState) {
    return product.deliverable!
        ? widget.market.isOpenNow
            ? ValueListenableBuilder(
                valueListenable:
                    sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
                builder: (context, value, child) {
                  var productInCart = sl<CartUtils>().isProductInCart(product);
                  return productInCart
                      ? MButton(
                          leading: Icon(
                            IconlyBroken.delete,
                            color: scheme.primary,
                          ),
                          bordered: true,
                          onTap: () => sl<CartUtils>().removeProduct(product),
                          // onTap: () => cartBloc.add(
                          //   OnProductOrderRemoveRequested(
                          //       product: product,
                          //       reward: discountBloc.state.reward ??
                          //           const Reward()),
                          // ),
                          text: 'delete_from_cart'.tr(),
                        )
                      : MButton(
                          activated: widget.market.isOpenNow,
                          leading: const Icon(IconlyBroken.plus),
                          onTap: () => sl<CartUtils>().addProduct(
                              product: product, quantity: 1, options: []),
                          text:
                              '${'add_to_cart'.tr()}( ${(productOrderState.price + productOrderState.optionsPrice).toInt() * productOrderState.quantity.toInt()}دج )',
                        );
                })
            : Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  'closed_market'.tr(),
                  textAlign: TextAlign.center,
                ),
              )
        : Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              'product_not_available'.tr(),
              textAlign: TextAlign.center,
            ),
          );
  }

  void addProductToCart(ProductOrderState state, Offer product,
      [String? onRedirectTo]) {
    print(discountBloc.state.reward.toString());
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
