import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:iconly/iconly.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/discount_bloc/discount_bloc.dart';
import 'package:market/app/application/order_bloc/order_bloc.dart';
import 'package:market/app/locator.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/data/local_data_source/cart_Utils.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:market/presentation/cart/view_model/get_delivery_fee_view_model.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/ui/ticket_clipper.dart';
import '../../app/application/cart_bloc/cart_bloc.dart';
import '../../app/application/delivry_fee_bloc/delivery_bloc.dart';
import '../../app/application/location_bloc/location_bloc.dart';
import '../../app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../app/router.dart';
import '../../app/theme/text_styles.dart';
import '../../core/helpers/base_state.dart';
import '../../models/gift.dart';
import '../../models/option.dart';
import '../../models/product_order.dart';
import '../home/views/home_screen.dart';

class CartScreen extends StatefulWidget {
  static const route = '/CartScreen';

  const CartScreen({Key? key, required this.serviceFee}) : super(key: key);
  final double? serviceFee;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // CartBloc get cartBloc => context.read<CartBloc>();

  // LocationBloc get locationBloc => context.read<LocationBloc>();

  DiscountBloc get discountBloc => context.read<DiscountBloc>();

  OrderBloc get orderBloc => context.read<OrderBloc>();

  late TextEditingController noteController;

  @override
  void initState() {
    noteController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  Widget _buildAddressSection() {
    return BlocProvider(
      create: (context) => GetDeliveryFeeViewModel()
        ..fetchDeliveryFee(id: LocationBloc.market.id),
      child: BlocBuilder<GetDeliveryFeeViewModel, BaseState<DeliveryFeeState>>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      height: 45,
                      width: context.width,
                      color: Colors.grey,
                    ),
                  ),
                  Text('address_waiting'.tr()),
                ],
              ),
            );
          }
          if (state.isSuccess) {
            return Container(
                width: context.width,
                color: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(
                        //   '${'address'.tr()}${state.deliveryinfo!.address!}',
                        //   overflow: TextOverflow.ellipsis,
                        // ),
                        if ((state.data!.deliveryInfo?.deliveryFee ?? 0) >
                            0) ...[
                          Row(
                            children: [
                              Text('delivery_charge'.tr()),
                              Text(
                                '${(state.data?.deliveryInfo!.deliveryFee ?? 0)} دج  ',
                                style: TextStyle(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ] else if ((state.data?.deliveryInfo!.deliveryFee ??
                                0) ==
                            -1)
                          Text(
                            'out_of_range'.tr(),
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          )
                        else
                          Text(
                            'free_delivery'.tr(),
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          )
                      ],
                    ),
                    const Icon(Icons.refresh),
                  ],
                )).ripple(() {
              context
                  .read<DeliveryFeeBloc>()
                  .getDeliveryFee(LocationBloc.market.id!);
            });
          }
          if (state.exception != null) {
            state.exception?.maybeWhen(
              orElse: () => Container(
                width: context.width,
                color: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        'connection_error'.tr(),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                    const Icon(Icons.refresh),
                  ],
                ),
              ).ripple(() {
                context
                    .read<DeliveryFeeBloc>()
                    .getDeliveryFee(LocationBloc.market.id!);
              }),
            );
          }
          return SizedBox();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // discountBloc.add(OnCheckDiscount());
    return Builder(builder: (context) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          title: Text('cart'.tr()),
        ),
        body: ListenableBuilder(
            listenable: sl<Box>().listenable(keys: [LocaleDataKeys.cart.name]),
            builder: (context, child) {
              final cart = sl<CartUtils>().products;
              final totalPrice = sl<CartUtils>().totalPrice();
              return _buildLoadedSection(
                products: cart,
                totalPrice: totalPrice.toInt(),
                context: context,
              );
            }),
      );
    });
  }

  Widget _buildCouponSection() {
    return BlocBuilder<DiscountBloc, DiscountState>(
      builder: (context, state) {
        if (state.hasDiscount && state.reward!.type == RewardType.discount) {
          return ClipPath(
            clipper: TicketClipper(37.5, 10),
            child: Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(5)),
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(10),
              width: context.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/img/logo_red_bg.png',
                    height: 45,
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'u_have_discount'.tr()}${state.reward!.value} دج ',
                          style: const TextStyle(color: Colors.white),
                          overflow: TextOverflow.visible,
                          maxLines: 2,
                        ),
                        Text(
                          'discount_details'.tr(),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.white),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildLoadedSection(
      {required List<ProductOrder> products,
      required int totalPrice,
      // required double serviceFee,
      required BuildContext context}) {
    return Column(
      children: [
        _buildAddressSection(),
        _buildServiceFee(),
        _buildCouponSection(),
        _buildNoteSection(),
        _buildProductsList(products, context),
        const SizedBox(height: 5),
        _button(
          totalPrice,
          products,
        ),
      ],
    );
  }

  Widget _buildServiceFee() {
    if (widget.serviceFee == 0) {
      return const SizedBox();
    }
    return Container(
        width: context.width,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (widget.serviceFee! > 0) ...[
              Text("${'service_fee'.tr()} :"),
              Text(
                '${formatDouble(widget.serviceFee ?? 0)} دج  ',
                style: TextStyle(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ));
  }

  Widget _buildNoteSection() {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.all(5),
      height: 60,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: noteController,
        decoration: InputDecoration(
          icon: const Icon(IconlyBroken.edit),
          border: InputBorder.none,
          hintText: 'add_note'.tr(),
        ),
        style: const TextStyle(height: 0.9),
        expands: true,
        maxLines: null,
        minLines: null,
      ),
    );
  }

  Widget _buildProductsList(List<ProductOrder> products, BuildContext context) {
    if (products.isEmpty) {
      context.read<DeliveryFeeBloc>().getDeliveryFee(LocationBloc.market.id!);
    }
    return Expanded(
      child: ListView.builder(
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          itemCount: products.length,
          padding: const EdgeInsets.only(bottom: 50, left: 5, right: 5),
          itemBuilder: (context, index) {
            var productOrder = products[index];
            return BlocConsumer<DiscountBloc, DiscountState>(
              listener: (context, state) {
                if (state.discountStates == DiscountStates.loaded &&
                    state.hasDiscount) {
                  if (state.reward!.type == RewardType.freeDelivery) {
                    context.read<DeliveryFeeBloc>().setFreeDelivery(true);
                  } else {
                    context.read<DeliveryFeeBloc>().setFreeDelivery(false);
                  }
                } else if (state.discountStates == DiscountStates.loaded &&
                    !state.hasDiscount &&
                    context.read<DeliveryFeeBloc>().state.locationState !=
                        DeliveryStates.loading) {
                  context
                      .read<DeliveryFeeBloc>()
                      .getDeliveryFee(LocationBloc.market.id!);
                }
              },
              builder: (context, state) {
                return _buildProductOrderSection(productOrder);
              },
            );
          }),
    );
  }

  Future _showDialog({
    required BuildContext context,
    String? msg,
    Widget? body,
  }) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: scheme.primary,
            content: body ?? Text(msg!, textAlign: TextAlign.center),
            actions: <Widget>[
              Center(
                  child: TextButton(
                      onPressed: () {
                        discountBloc.add(OnCheckDiscount());
                        context.goNamed(Routes.home.name);
                        // Navigator.pushNamedAndRemoveUntil(
                        //     context, HomeScreen.route, (route) => false);
                      },
                      child: Text(
                        "exit".tr(),
                        style: const TextStyle(color: Colors.white),
                      )))
            ],
          );
        });
  }

  Widget _button(
    int totalPrice,
    List<ProductOrder> products,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          // if (state.orderState == OrderStates.added) {
          //   if (discountBloc.state.hasDiscount) {
          //     discountBloc.add(OnRemoveDiscount());
          //   }
          //   cartBloc.add(OnInitializeCart());
          //   _showDialog(
          //       context: context,
          //       body: ClipPath(
          //         clipper: TicketClipper(context.height / 4, 15),
          //         child: Container(
          //           padding: const EdgeInsets.all(5),
          //           color: Colors.white,
          //           height: context.height / 2,
          //           child: Column(
          //             mainAxisAlignment: MainAxisAlignment.spaceAround,
          //             children: [
          //               Lottie.asset('assets/lottie/deliveryman.json',
          //                   width: context.width / 2),
          //               Text(
          //                 'order_added'.tr(),
          //                 textAlign: TextAlign.center,
          //               ),
          //               Text(
          //                 'jibli'.tr(),
          //                 textAlign: TextAlign.center,
          //               ),
          //             ],
          //           ),
          //         ),
          //       ));
          //   Future.delayed(
          //     const Duration(seconds: 3),
          //     () {
          //       // discountBloc.add(OnCheckDiscount());
          //       // return Navigator.pushNamedAndRemoveUntil(
          //       //     context, HomeScreen.route, (route) => false);
          //     },
          //   );
          // } else if (state.orderState == OrderStates.error) {
          //   cartBloc.add(OnInitializeCart());
          //   Navigator.pop(context);
          //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          //       backgroundColor: scheme.primary,
          //       content: Text(
          //         state.msg ?? 'connection_error'.tr(),
          //         style: TextStyles.body.copyWith(color: Colors.white),
          //         textAlign: TextAlign.center,
          //       )));
          // }
        },
        builder: (context, orderState) {
          if (orderState.orderState == OrderStates.sending) {
            return SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Shimmer.fromColors(
                    highlightColor: Colors.white,
                    baseColor: Theme.of(context).primaryColor,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Colors.grey,
                      ),
                      height: 50,
                      width: context.width - 20,
                    ),
                  ),
                  Text(
                    'adding_order'.tr(),
                    style: const TextStyle(color: Colors.white),
                  )
                ],
              ),
            );
          } else {
            return BlocBuilder<DeliveryFeeBloc, DeliveryState>(
              builder: (context, cartState) {
                Reward? reward = discountBloc.state.reward;
                return SafeArea(
                  child: MButton(
                      onTap: () {
                        if (orderBloc.state.orderState != OrderStates.sending) {
                          orderBloc.add(
                            OnAddNewOrder(
                              products,
                              context.read<DeliveryFeeBloc>().address!,
                              cartState.deliveryinfo!.deliveryFee.toDouble(),
                              reward,
                              noteController.text,
                              widget.serviceFee ?? 0,
                            ),
                          );
                        }
                      },
                      activated: cartState.deliveryinfo != null &&
                          cartState.deliveryinfo!.deliveryFee != -1 &&
                          products.isNotEmpty &&
                          cartState.locationState == DeliveryStates.loaded,
                      text:
                          '${'order_now'.tr()}  (${totalPrice + (cartState.deliveryinfo?.deliveryFee ?? 0) + (widget.serviceFee ?? 0)}دج)'),
                );
              },
            );
          }
        },
      ),
    );
  }

  Widget _buildProductOrderSection(ProductOrder productOrder) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          '${productOrder.product?.localizedName ?? ""}   (${productOrder.quantity!.toInt()})',
        ),
        subtitle:
            productOrder.options != null && productOrder.options!.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: productOrder.options!
                        .map((e) => Text(
                              e.name,
                              overflow: TextOverflow.ellipsis,
                            ))
                        .toList(),
                  )
                : Text(
                    'no_option'.tr(),
                  ),
        leading: IconButton(
          onPressed: () {
            // cartBloc.add(
            //   OnProductOrderRemoveRequested(
            //       product: productOrder.product!,
            //       reward: discountBloc.state.reward ?? const Reward()),
            // );
          },
          icon: Icon(
            IconlyBroken.delete,
            size: 24,
            color: Theme.of(context).primaryColor,
          ),
        ),
        trailing: buildProductPriceText(productOrder),
      ),
    );
  }

  Widget buildProductPriceText(ProductOrder productOrder) {
    return Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Text(
        '${_productOrderTotalPrice(productOrder)} دج ',
      ),
    );
  }

  int _productOrderTotalPrice(ProductOrder productOrder) {
    var total = 0;
    total = total +
        ((productOrder.product!.discountPrice ??
                    productOrder.product!.price! +
                        _optionsPrice(productOrder.options!)) *
                productOrder.quantity!)
            .toInt();
    return total;
  }

  double _optionsPrice(List<Option> options) {
    var optionsPrice = 0.0;
    for (var i = 0; i < options.length; i++) {
      optionsPrice = optionsPrice + options[i].price!;
    }

    return optionsPrice;
  }
}

String formatDouble(double number) {
  return number % 1 == 0 ? number.toInt().toString() : number.toString();
}
