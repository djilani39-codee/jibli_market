import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:iconly/iconly.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/discount_bloc/discount_bloc.dart';
import 'package:market/app/locator.dart';
import 'package:market/app/theme.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:market/core/controllers/location_controller.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/local_data_source/cart_utils.dart';
import 'package:market/models/delivery_company.dart';
import 'package:market/data/local_data_source/discount_local_data_source.dart';
import 'package:market/data/local_data_source/delivery_offers.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';
import 'package:market/presentation/cart/view_model/add_order_view_model.dart';
import 'package:market/presentation/cart/view_model/get_delivery_fee_view_model.dart';
import 'package:market/presentation/widgets/loading_widget.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/mbutton.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/ui/ticket_clipper.dart';
import '../../app/router.dart';
import '../../core/helpers/base_state.dart';
import '../../core/loast.dart';
import '../../models/address.dart';
import '../../models/gift.dart';
import '../../models/option.dart';
import '../../models/order.dart';
import '../../models/product_order.dart';
import '../login/complete_phone.dart';

class CartScreenArgs {
  final String marketID;
  final double? serviceFee;
  final double? preparationFee;
  final bool preparationFeeEnabled;
  final String? offerID;

  CartScreenArgs({
    required this.marketID,
    this.serviceFee,
    this.preparationFee,
    this.preparationFeeEnabled = false,
    this.offerID,
  });
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.args});

  final CartScreenArgs args;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController noteController = TextEditingController();
  final TextEditingController companyMessageController =
      TextEditingController();

  // late final DiscountBloc _discountBloc;
  // late final OrderBloc _orderBloc;
  final AddOrderVm addOrderVm = AddOrderVm();
  ValueNotifier<Reward?> reward = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    getReward();
  }

  getReward() async {
    try {
      reward.value = await sl<DiscountStorageController>().getReward();
    } catch (_) {}
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  /// The offer that should waive the delivery fee.
  ///
  /// The offers banner already knows the offer id. When the cart is opened
  /// from a market instead, the same offer product is added manually, so we
  /// detect it among the cart products.
  String? get _offerId {
    final offerID = widget.args.offerID;
    if (offerID != null && offerID.isNotEmpty) {
      return offerID;
    }

    try {
      final productIds = sl<CartUtils>()
          .products
          .map((productOrder) => productOrder.product.id)
          .whereType<String>();
      return DeliveryOffers.offerIdIn(productIds);
    } catch (_) {
      return null;
    }
  }

  /// A delivery offer waives the service fee as well as the delivery fee.
  bool get _waiveServiceFee => _offerId != null;

  /// The service fee that will actually be charged.
  double get _serviceFee {
    final serviceFee = widget.args.serviceFee ?? 0;
    return _waiveServiceFee ? 0 : serviceFee;
  }

  double get _preparationFee {
    if (!widget.args.preparationFeeEnabled) return 0;
    final fee = widget.args.preparationFee ?? 0;
    return fee < 0 ? 0 : fee;
  }

  void _refreshDeliveryFee(BuildContext context) {
    if (widget.args.marketID.isEmpty) {
      return;
    }

    context.read<GetDeliveryFeeViewModel>().fetchDeliveryFee(
          id: widget.args.marketID,
          offerId: _offerId,
          forceRefresh: true,
        );
  }

  Future<void> _handleCheckout(
      {required List<ProductOrder> products,
      required Reward? reward,
      required DeliveryFeeState? deliveryState}) async {
    if (products.isEmpty) {
      return;
    }

    if (DeliveryCompanies.selected != null &&
        companyMessageController.text.trim().isEmpty) {
      showErrorToast('الصق رسالة شركة التوصيل قبل تأكيد الطلب');
      return;
    }

    if (widget.args.marketID.isEmpty) {
      // _showSnackBar('تعذر تحديد المتجر الحالي');
      return;
    }

    // Only coordinates are needed here: the readable address already came
    // back from the delivery-fee request. This avoids paying for another
    // Google reverse-geocoding call at checkout.
    final coordinates = await sl<LocationController>().getCurrentCoordinates();
    if (!mounted) {
      return;
    }

    if (coordinates == null) {
      // _showSnackBar('تعذر تحديد موقعك الحالي');
      return;
    }

    final deliveryInfo = deliveryState?.deliveryInfo;
    final address = Address()
      ..latitude = coordinates.latitude
      ..longitude = coordinates.longitude
      ..address = deliveryInfo?.address
      ..description = deliveryInfo?.plusCode ?? deliveryInfo?.address;

    final deliveryFee = reward?.type == RewardType.freeDelivery
        ? 0.0
        : (deliveryState?.deliveryInfo?.deliveryFee ?? 0).toDouble();
    addOrderVm.addOrder(
        products: products,
        address: address,
        deliveryFee: deliveryFee,
        note: _orderNote(),
        serviceFee: _serviceFee,
        reward: reward);
  }

  String? _orderNote() {
    final company = DeliveryCompanies.selected;
    final userNote = noteController.text.trim();
    final companyNote = company == null
        ? ''
        : 'شركة التوصيل: ${company.name}\nرسالة الشركة: ${companyMessageController.text.trim()}';
    final note = [userNote, companyNote].where((e) => e.isNotEmpty).join('\n');
    return note.isEmpty ? null : note;
  }

  Widget _buildDeliveryCompanySection() {
    final company = DeliveryCompanies.selected;
    if (company == null) return const SizedBox.shrink();
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('التوصيل عبر: ${company.name}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          TextField(
            controller: companyMessageController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'الصق هنا رسالة الطلب التي استلمتها من شركة التوصيل',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSuccessDialog() {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          content: ClipPath(
            clipper: TicketClipper(context.height / 4, 15),
            child: Container(
              padding: const EdgeInsets.all(12),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    'assets/lottie/deliveryman.json',
                    width: context.width / 2.5,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'تم إرسال طلبك بنجاح',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'سنتابع تجهيز الطلب والتوصيل في أقرب وقت',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            Center(
              child: TextButton(
                onPressed: () {
                  context.pop();
                  context.goNamed(Routes.markets.name);
                },
                child: Text(
                  'exit'.tr(),
                  // style: TextStyle(color: scheme.primary),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Future<void> _onOrderStateChanged(
  //     BuildContext context, OrderState state) async {
  //   if (state.orderState == OrderStates.added) {
  //     await sl<CartUtils>().clearCart();
  //     noteController.clear();
  //     // if (_discountBloc.state.hasDiscount) {
  //     //   _discountBloc.add(OnRemoveDiscount());
  //     // }
  //     if (!mounted) {
  //       return;
  //     }
  //     await _showSuccessDialog();
  //     return;
  //   }
  //
  //   if (state.orderState == OrderStates.error) {
  //     // _showSnackBar(state.msg ?? 'connection_error'.tr());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: addOrderVm),
        BlocProvider(
          create: (context) => GetDeliveryFeeViewModel()
            ..fetchDeliveryFee(
              id: widget.args.marketID,
              offerId: _offerId,
            ),
        ),
      ],
      child: BlocListener<AddOrderVm, BaseState<OrderResponse>>(
        listener: (context, state) {
          if (state.isSuccess && (state.data?.success ?? false)) {
            final applied = reward.value;
            final leftover = applied?.type == RewardType.discount
                ? (applied!.value ?? 0) - sl<CartUtils>().productsSubtotal()
                : 0.0;
            _showSuccessDialog();
            sl<CartUtils>().clearCart();
            noteController.clear();
            companyMessageController.clear();
            DeliveryCompanies.selected = null;
            if (applied != null && leftover > 0) {
              sl<DiscountStorageController>().saveReward(Reward(
                  type: RewardType.discount,
                  value: leftover.round(),
                  title: applied.title));
            } else {
              sl<DiscountStorageController>().deleteReward();
            }
            return;
          }
          if (state.exception != null) {
            state.exception?.maybeWhen(
              orElse: () => showErrorToast("something_went_wrong".tr()),
              other: (m) => showErrorToast("something_went_wrong".tr()),
              network: () => showErrorToast("no_connection".tr()),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            title: Text('cart'.tr()),
            actions: [
              // IconButton(
              //     onPressed: () {
              //       _showSuccessDialog();
              //     },
              //     icon: Icon(Icons.add))
            ],
          ),
          body: ListenableBuilder(
            listenable: Listenable.merge([
              reward,
              sl<Box>().listenable(keys: [LocaleDataKeys.cart.name])
            ]),
            builder: (context, child) {
              final products = sl<CartUtils>().products;

              final totalPrice =
                  sl<CartUtils>().totalPrice(reward: reward.value);

              if (products.isEmpty) {
                return _buildEmptySection();
              }

              return _buildLoadedSection(
                products: products,
                totalPrice: totalPrice,
                reward: reward.value,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmptySection() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/empty-box.json',
              width: context.width * 0.55,
            ),
            const SizedBox(height: 16),
            Text(
              'السلة فارغة حالياً',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'أضف بعض المنتجات ثم عد لإتمام الطلب',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            MButton(
              onTap: () {
                if (Navigator.of(context).canPop()) {
                  context.pop();
                } else {
                  context.goNamed(Routes.markets.name);
                }
              },
              text: 'متابعة التسوق',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressSection(Reward? reward) {
    return BlocBuilder<GetDeliveryFeeViewModel, BaseState<DeliveryFeeState>>(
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
                    margin:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    height: 52,
                    width: context.width,
                    color: Colors.grey,
                  ),
                ),
                Text('address_waiting'.tr()),
              ],
            ),
          );
        }

        if (state.isSuccess && state.data != null) {
          final deliveryInfo = state.data!.deliveryInfo;

          final int deliveryFee = () {
            if (deliveryInfo?.deliveryFee != null) {
              return reward?.type == RewardType.freeDelivery
                  ? 0
                  : (deliveryInfo?.deliveryFee ?? -1);
            }
            return -1;
          }();

          final address = deliveryInfo?.address ?? '';

          return InkWell(
            onTap: () => _refreshDeliveryFee(context),
            child: Container(
              width: context.width,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 📍 Address
                        if (address.isNotEmpty) ...[
                          Text(
                            address,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                        ],

                        /// 🚚 Delivery State
                        Builder(
                          builder: (_) {
                            if (deliveryFee == -1) {
                              return Text(
                                'out_of_range'.tr(),
                                style: Theme.of(context).textTheme.bodySmall,
                              );
                            }

                            if (deliveryFee == 0) {
                              return Text(
                                'free_delivery'.tr(),
                                style: Theme.of(context).textTheme.bodySmall,
                              );
                            }

                            return Row(
                              children: [
                                Text('delivery_charge'.tr()),
                                Text(
                                  ' $deliveryFee دج',
                                  style: TextStyle(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.refresh),
                ],
              ),
            ),
          );
        }
        return InkWell(
          onTap: () {
            _refreshDeliveryFee(context);
          },
          child: Container(
            width: context.width,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    state.exception != null
                        ? 'connection_error'.tr()
                        : 'تعذر تحديد رسوم التوصيل حالياً',
                    overflow: TextOverflow.visible,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.refresh),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCouponSection() {
    return ValueListenableBuilder(
      valueListenable: reward,
      builder: (context, value, state) {
        if (value != null && value.type != RewardType.discount) {
          return Container(
            margin: const EdgeInsets.all(5),
            padding: const EdgeInsets.all(10),
            width: context.width,
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(5)),
            child: Text(
              value.type == RewardType.freeDelivery
                  ? 'free_next_delivery'.tr()
                  : value.title ?? '',
              style: const TextStyle(color: Colors.white),
            ),
          );
        }
        if (value?.type == RewardType.discount) {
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
                          '${'u_have_discount'.tr()}${reward.value!.value} دج ',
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
        if (value?.type == RewardType.gift) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.card_giftcard,
                      color: Color(0xFFD62828),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'جائزتك: ${value?.title ?? ''} 🎁 (سيتم تأكيدها مع الطلب)',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildLoadedSection({
    required List<ProductOrder> products,
    required double totalPrice,
    required Reward? reward,
  }) {
    return Column(
      children: [
        _buildAddressSection(reward),
        _buildServiceFee(),
        _buildPreparationFee(),
        _buildCouponSection(),
        _buildDeliveryCompanySection(),
        _buildNoteSection(),
        const SizedBox(height: 5),
        _buildProductsList(products),
        const SizedBox(height: 5),
        _button(totalPrice, products, reward),
      ],
    );
  }

  Widget _buildServiceFee() {
    final originalServiceFee = widget.args.serviceFee ?? 0;
    // Keep the row hidden when the market has no service fee at all, but show
    // `0 دج` when a delivery offer waives an existing fee.
    if (originalServiceFee == 0) {
      return const SizedBox();
    }
    return Container(
        width: context.width,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            Text("${'service_fee'.tr()} :"),
            Text(
              '${formatDouble(_serviceFee)} دج  ',
              style: TextStyle(
                color: scheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ));
  }

  Widget _buildPreparationFee() {
    if (!widget.args.preparationFeeEnabled || _preparationFee <= 0) {
      return const SizedBox();
    }
    return Container(
      width: context.width,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        children: [
          const Text('رسوم التجهيز : '),
          Text(
            '${formatDouble(_preparationFee)} دج  ',
            style: TextStyle(
              color: scheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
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

  Widget _buildProductsList(List<ProductOrder> products) {
    return Expanded(
      child: ListView.separated(
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          itemCount: products.length,
          padding: const EdgeInsets.only(bottom: 50, left: 5, right: 5),
          separatorBuilder: (_, __) => const SizedBox(height: 4),
          itemBuilder: (context, index) {
            final productOrder = products[index];
            return _buildProductOrderSection(productOrder);
          }),
    );
  }

  Widget _button(
      double totalPrice, List<ProductOrder> products, Reward? reward) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: BlocBuilder<GetDeliveryFeeViewModel, BaseState<DeliveryFeeState>>(
        builder: (context, deliveryState) {
          final deliveryFee = reward?.type == RewardType.freeDelivery
              ? 0
              : (deliveryState.data?.deliveryInfo?.deliveryFee ?? 0);
          return BlocBuilder<AddOrderVm, BaseState>(
            builder: (context, orderState) {
              return SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: kPadding.copyWith(top: 0, bottom: 0),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        disabledBackgroundColor:
                            AppTheme.secondaryColor.withValues(alpha: .5),
                      ),
                      onPressed: deliveryState.isSuccess &&
                              deliveryState.data?.deliveryInfo?.deliveryFee !=
                                  null
                          ? () {
                              if (addOrderVm.state.isLoading) {
                                return;
                              }
                              if (!sl<AuthUtils>().userIsContentPhone()) {
                                showWarningToast("complete_phone_first".tr());
                                CompletePhoneView.open(context: context).then(
                                  (value) {
                                    if (value == true) {
                                      _handleCheckout(
                                        products: products,
                                        reward: reward,
                                        deliveryState: deliveryState.data,
                                      );
                                    }
                                  },
                                );
                                return;
                              }
                              _handleCheckout(
                                products: products,
                                reward: reward,
                                deliveryState: deliveryState.data,
                              );
                            }
                          : null,
                      child: () {
                        if (orderState.isLoading) {
                          return LoadingWidget();
                        }
                        return Text(
                            '${'order_now'.tr()}  (${formatDouble(totalPrice + deliveryFee + _serviceFee + _preparationFee)} دج)');
                      }(),
                    ),
                  ),
                ),
              );
            },
          );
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        title: Text(
          productOrder.product.localizedName,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (productOrder.options.isNotEmpty)
              ...productOrder.options.map(
                (e) => Text(
                  e.name,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              Text('no_option'.tr()),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _quantityAction(
                  icon: Icons.remove,
                  onTap: () async {
                    await sl<CartUtils>()
                        .decreaseQuantity(productOrder.product);
                    if (!mounted) {
                      return;
                    }
                    context.read<DiscountBloc>().add(OnCheckDiscount());
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(productOrder.quantity.toInt().toString()),
                ),
                _quantityAction(
                  icon: Icons.add,
                  onTap: () async {
                    await sl<CartUtils>()
                        .increaseQuantity(productOrder.product);
                    if (!mounted) {
                      return;
                    }
                    context.read<DiscountBloc>().add(OnCheckDiscount());
                  },
                ),
              ],
            ),
          ],
        ),
        leading: IconButton(
          onPressed: () async {
            await sl<CartUtils>().removeProduct(productOrder.product);
            if (!mounted) {
              return;
            }
            context.read<DiscountBloc>().add(OnCheckDiscount());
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

  Widget _quantityAction({
    required IconData icon,
    required Future<void> Function() onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          size: 16,
          color: scheme.primary,
        ),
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
    return ((productOrder.price + _optionsPrice(productOrder.options)) *
            productOrder.quantity)
        .toInt();
  }

  double _optionsPrice(List<Option> options) {
    var optionsPrice = 0.0;
    for (var i = 0; i < options.length; i++) {
      optionsPrice = optionsPrice + options[i].price;
    }

    return optionsPrice;
  }
}

String formatDouble(double number) {
  return number % 1 == 0 ? number.toInt().toString() : number.toString();
}
