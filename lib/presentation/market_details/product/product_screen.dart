// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:iconly/iconly.dart';
// import 'package:market/app/application/cart_bloc/cart_bloc.dart';
// import 'package:market/app/application/discount_bloc/discount_bloc.dart';
// import 'package:market/app/application/product_order_bloc/product_order_bloc.dart';
// import 'package:market/app/theme/extension.dart';
// import 'package:market/utils/ui/animated_sticky_header/colors.dart';
// import 'package:market/utils/ui/mbutton.dart';
// import 'package:shimmer/shimmer.dart';
//
// import '../../../../utils/ui/animated_sticky_header/ficon_button.dart';
// import '../../../../utils/ui/quantity_button.dart';
// import '../../../app/application/location_bloc/location_bloc.dart';
// import '../../../app/theme/text_styles.dart';
// import '../../../models/gift.dart';
// import '../../../models/option.dart';
// import '../../../models/product.dart';
// import '../../cart/cart_screen.dart';
//
// class ProductScreen extends StatefulHookWidget {
//   static const route = '/ProductScreen';
//   final Offer product;
//   final double? serviceFee;
//
//   const ProductScreen({
//     Key? key,
//     required this.product,
//     required this.serviceFee,
//   }) : super(key: key);
//
//   @override
//   State<ProductScreen> createState() => _ProductScreenState();
// }
//
// class _ProductScreenState extends State<ProductScreen> {
//   CartBloc get cartBloc => context.read<CartBloc>();
//
//   ProductOrderBloc get productOrderBloc => context.read<ProductOrderBloc>();
//
//   DiscountBloc get discountBloc => context.read<DiscountBloc>();
//
//   @override
//   void initState() {
//     if (cartBloc.isProductInCart(widget.product)) {
//       final productOrder = cartBloc.productOrder(widget.product);
//       productOrderBloc.add(OnProductOrderUpdated(
//           quantity: (productOrder.quantity ?? 1),
//           options: productOrder.options ?? [],
//           price: widget.product.price!,
//           product: widget.product));
//     }
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ProductOrderBloc, ProductOrderState>(
//       builder: (_, state) {
//         return Scaffold(
//           backgroundColor: Colors.white,
//           appBar: AppBar(
//             automaticallyImplyLeading: true,
//             actions: [
//               FIconButton(
//                 size: 30,
//                 onPressed: () => Navigator.pushNamed(context, CartScreen.route),
//                 icon: BlocBuilder<CartBloc, CartState>(
//                   builder: (context, state) {
//                     return Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(top: 5.0),
//                           child: Text(
//                             state.products.length.toString(),
//                             style: TextStyles.caption.copyWith(
//                               fontWeight: FontWeight.w700,
//                               color: Theme.of(context).primaryColor,
//                             ),
//                           ),
//                         ),
//                         const Icon(IconlyLight.bag_2),
//                       ],
//                     );
//                   },
//                 ),
//                 backgroundColor: Colors.white,
//               ),
//             ],
//             title: Text(widget.product?.localizedName??""),
//           ),
//           body: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(10.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   //_buildFoodImageSection(widget.product.image!.url!),
//                   //_buildPriceAndQuantitySection(state.quantity, state.price),
//                   // _buildDescriptionSection(
//                   //     Offer.descriptionString(widget.product, context)),
//                   _buildOptionsSection(widget.product.options!, state.quantity),
//                 ],
//               ),
//             ),
//           ),
//           bottomNavigationBar: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//             child: _buildCartButton(
//               widget.product,
//               state,
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildPriceAndQuantitySection(double quantity, double price) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 30),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               quantityButton(
//                 () {
//                   productOrderBloc.add(OnQuantityChanged(quantity + 1));
//                   if (cartBloc.isProductInCart(widget.product)) {
//                     cartBloc.add(OnCartUpdated(
//                       product: widget.product,
//                       quantity: quantity + 1,
//                       options: cartBloc.productOrder(widget.product).options,
//                       reward: discountBloc.state.reward ?? const Reward(),
//                     ));
//                   }
//                 },
//                 Icon(
//                   Icons.add,
//                   color: scheme.primary,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 (quantity.toInt()).toString(),
//                 style: TextStyles.title.copyWith(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(width: 10),
//               quantityButton(
//                 () {
//                   if (quantity > 1) {
//                     productOrderBloc.add(OnQuantityChanged(quantity - 1));
//                     if (cartBloc.isProductInCart(widget.product)) {
//                       cartBloc.add(OnCartUpdated(
//                         product: widget.product,
//                         quantity: quantity - 1,
//                         options: cartBloc.productOrder(widget.product).options,
//                         reward: discountBloc.state.reward ?? const Reward(),
//                       ));
//                     }
//                   }
//                 },
//                 Icon(
//                   Icons.remove,
//                   color: scheme.primary,
//                 ),
//               ),
//             ],
//           ),
//           widget.product.discountPrice != null
//               ? RichText(
//                   softWrap: true,
//                   text: TextSpan(children: [
//                     TextSpan(
//                         text:
//                             '${(widget.product.price!.toInt() * quantity.toInt()).toString()} دج ',
//                         style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                               decoration: TextDecoration.lineThrough,
//                               color: Colors.grey,
//                             )),
//                     const TextSpan(text: '   '),
//                     TextSpan(
//                         text:
//                             '${(widget.product.discountPrice!.toInt() * quantity.toInt()).toString()} دج ',
//                         style: Theme.of(context).textTheme.bodyLarge)
//                   ]),
//                 )
//               : Text(
//                   '${(widget.product.price!.toInt() * quantity.toInt()).toString()} دج ',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w800,
//                     color: Theme.of(context).colorScheme.secondary,
//                     fontSize: 22.5,
//                   )),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDescriptionSection(String description) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 20),
//       child: description.length > 8
//           ? ListTile(
//               title: Text(
//                 'ingredients'.tr(),
//                 style: TextStyles.title,
//               ),
//               // subtitle: Text(
//               //   Offer.descriptionString(widget.product, context),
//               // )
//       )
//           : const SizedBox(),
//     );
//   }
//
//   Widget _buildFoodImageSection(String url) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(10),
//       child: CachedNetworkImage(
//         imageUrl: url,
//         height: context.width / 1.5,
//         fit: BoxFit.cover,
//         width: context.width - 20,
//         placeholder: (context, _) {
//           return Shimmer.fromColors(
//             highlightColor: Colors.grey.shade100,
//             baseColor: Colors.grey.shade300,
//             child: Container(
//               height: context.width / 1.5,
//               width: context.width - 20,
//               color: Colors.grey,
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildOptionsSection(List<Option> options, double quantity) {
//     if (options.isEmpty) {
//       return const SizedBox();
//     }
//     return Padding(
//       padding: const EdgeInsets.only(top: 20),
//       child: ListTile(
//           title: Text('options'.tr(), style: TextStyles.title),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: options
//                 .map((e) =>
//                     _buildOptionItem(e, productOrderBloc.isOptionSelected(e)))
//                 .toList(),
//           )),
//     );
//   }
//
//   Widget _buildOptionItem(Option option, bool selected) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Checkbox(
//                   value: selected,
//                   onChanged: (value) {
//                     if (!selected) {
//                       productOrderBloc.add(OnOptionAdded(option));
//                       productOrderBloc.state.options.add(option);
//                       if (cartBloc.isProductInCart(widget.product)) {
//                         cartBloc.add(OnCartUpdated(
//                           quantity: productOrderBloc.state.quantity,
//                           options: productOrderBloc.state.options,
//                           product: widget.product,
//                           reward: discountBloc.state.reward ?? const Reward(),
//                         ));
//                       }
//                     } else {
//                       productOrderBloc.add(OnOptionRemoved(option));
//                       if (cartBloc.isProductInCart(widget.product)) {
//                         cartBloc.add(OnCartUpdated(
//                           quantity: productOrderBloc.state.quantity,
//                           options: productOrderBloc.state.options,
//                           product: widget.product,
//                           reward: discountBloc.state.reward ?? const Reward(),
//                         ));
//                       }
//                     }
//                   }),
//               Text(
//                 option.optionName(context),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 color: selected ? scheme.primary : scheme.background),
//             child: Text(
//               '${option.price!.toInt() * productOrderBloc.state.quantity.toInt()} دج ',
//               style: TextStyle(
//                 color: selected ? Colors.white : scheme.primary,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCartButton(Offer product, ProductOrderState productOrderState) {
//     return !product.deliverable!
//         ? LocationBloc.market.isOpenNow
//             ? BlocBuilder<CartBloc, CartState>(
//                 builder: (context, cartState) {
//                   var productInCart = cartBloc.isProductInCart(product);
//                   return productInCart
//                       ? SafeArea(
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(elevation: 0),
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             child: Text('submit'.tr()),
//                           ),
//                         )
//                       : SafeArea(
//                           child: MButton(
//                             activated: LocationBloc.market.isOpenNow,
//                             leading: const Icon(IconlyBroken.plus),
//                             onTap: () {
//                               Navigator.pop(context);
//                               addProductToCart(productOrderState, product);
//                             },
//                             text:
//                                 '${'add_to_cart'.tr()}( ${(productOrderState.price + productOrderState.optionsPrice).toInt() * productOrderState.quantity.toInt()}دج )',
//                           ),
//                         );
//                 },
//               )
//             : Padding(
//                 padding: const EdgeInsets.all(10.0),
//                 child: Text(
//                   'closed_market'.tr(),
//                   textAlign: TextAlign.center,
//                 ),
//               )
//         : Padding(
//             padding: const EdgeInsets.all(10.0),
//             child: Text(
//               'product_not_available'.tr(),
//               textAlign: TextAlign.center,
//             ),
//           );
//   }
//
//   void addProductToCart(ProductOrderState state, Offer product,
//       [String? onRedirectTo]) {
//     cartBloc.add(OnProductOrderAddRequested(
//       price: state.price,
//       quantity: state.quantity,
//       options: state.options,
//       product: product,
//       reward: discountBloc.state.reward ?? const Reward(),
//     ));
//     if (onRedirectTo != null) {
//       Navigator.pushNamed(context, onRedirectTo);
//     }
//   }
// }
