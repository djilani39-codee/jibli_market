// import 'dart:ui' as ui;
//
// import 'package:circle_nav_bar/circle_nav_bar.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:iconly/iconly.dart';
// import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
// import 'package:market/app/application/auth_bloc/auth_bloc.dart';
// import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart';
// import 'package:market/app/application/order_cubit/order_cubit.dart';
// import 'package:market/app/application/settings_bloc/settings_bloc.dart';
// import 'package:market/app/infrastructure/repositories/order_repository.dart';
// import 'package:market/utils/ui/animated_sticky_header/colors.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// import '../../../app/infrastructure/repositories/marketCategory_repository.dart';
// import '../../../app/locator.dart';
// import '../../../app/theme/text_styles.dart';
// import '../../../models/order.dart';
// import '../../../models/user.dart';
// import '../../login/login_view.dart';
// import '../../orders/orders_tab.dart';
// import '../../wheel_of_luck/wheel_screen.dart';
// import '../../market_/views/markets_view.dart';
// import '../tabs/profile/profile_tab.dart';
//
// class HomeScreen extends StatefulWidget {
//   static const route = '/HomeScreen';
//
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen>
//     with SingleTickerProviderStateMixin {
//   int _tabIndex = 1;
//
//   int get tabIndex => _tabIndex;
//   final cubit = OrderCubit(sl<OrderRepository>());
//   late PagingController<int, Order> pagingController =
//       PagingController(firstPageKey: 1);
//
//   set tabIndex(int v) {
//     _tabIndex = v;
//     setState(() {});
//   }
//
//   late PageController pageController;
//
//   // MarketBloc get _marketBloc => context.read<MarketBloc>();
//
//   MarketCategoryBloc get _marketCategoryBloc =>
//       context.read<MarketCategoryBloc>();
//
//   // OrderBloc get _orderBloc => context.read<OrderBloc>();
//
//   // OfferBloc get _offerBloc => context.read<OfferBloc>();
//
//   SettingsBloc get _settingsBloc => context.read<SettingsBloc>();
//
//   @override
//   void initState() {
//     pageController = PageController(initialPage: _tabIndex);
//     // _marketBloc.add(OnFetchMarketsRequested());
//     _marketCategoryBloc.add(GetCategoriesList());
//     // _orderBloc.add(OnGetAllOrdersRequested());
//     // _offerBloc.add(GetAllOffers());
//     _settingsBloc.add(GetSettingsRequested());
//     // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//     //   getIt<SettingsRepository>().wheelState.addListener(() {
//     //     if (getIt<SettingsRepository>().wheelState.value != null &&
//     //         getIt<SettingsRepository>().wheelState.value!.active) {
//     //       if (int.parse((context.read<AuthBloc>().state as Authenticated)
//     //                   .user
//     //                   .address ??
//     //               "0") >=
//     //           (getIt<SettingsRepository>().wheelState.value!.points)) {
//     //         Navigator.pushNamed(
//     //           context,
//     //           WheelScreen.route,
//     //           arguments: (context.read<AuthBloc>().state as Authenticated).user,
//     //         );
//     //       }
//     //     }
//     //   });
//     // });
//     pagingController.addPageRequestListener(
//       (pageKey) {
//         cubit.getOrders(pageKey);
//       },
//     );
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     pageController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _makePhoneCall(String phone) async {
//     final Uri uri = Uri(
//       scheme: 'tel',
//       path: phone,
//     );
//     await launchUrl(uri);
//   }
//
//   PreferredSizeWidget get appBar => AppBar(
//         automaticallyImplyLeading: false,
//         leading: Image.asset(
//           'assets/img/logo.png',
//           height: 45,
//         ),
//         // title: BlocBuilder<AuthBloc, AuthState>(
//         //   builder: (context, state) {
//         //     if (state is Authenticated) {
//         //       return Column(
//         //         mainAxisAlignment: MainAxisAlignment.center,
//         //         crossAxisAlignment: CrossAxisAlignment.start,
//         //         children: [
//         //           if (state.user.name != null ||
//         //               (state.user.name?.isEmpty ?? false))
//         //             Text(
//         //               state.user.name ?? '',
//         //               style: const TextStyle(color: Colors.black87),
//         //             )
//         //           else
//         //             GestureDetector(
//         //               onTap: () => Navigator.of(context).pushNamed(
//         //                 '/EditProfile',
//         //                 arguments: User(
//         //                   name: state.user.name,
//         //                   phone: state.user.phone,
//         //                 ),
//         //               ),
//         //               child: Row(
//         //                 mainAxisSize: MainAxisSize.min,
//         //                 children: [
//         //                   Text(
//         //                     "edit_profile".tr(),
//         //                     style: Theme.of(context).textTheme.bodySmall,
//         //                   ),
//         //                   const SizedBox(width: 5),
//         //                   Icon(
//         //                     IconlyLight.edit,
//         //                     size: 18,
//         //                     color: scheme.primary,
//         //                   ),
//         //                 ],
//         //               ),
//         //             ),
//         //           ValueListenableBuilder(
//         //             valueListenable: sl<SettingsRepository>().wheelState,
//         //             builder: (context, value, child) {
//         //               if (sl<SettingsRepository>().wheelState.value !=
//         //                       null &&
//         //                   sl<SettingsRepository>()
//         //                       .wheelState
//         //                       .value!
//         //                       .active) {
//         //                 return _buildPointsTextSection(
//         //                     state.user,
//         //                     sl<SettingsRepository>()
//         //                         .wheelState
//         //                         .value!
//         //                         .points);
//         //               }
//         //               return const SizedBox.shrink();
//         //             },
//         //           ),
//         //         ],
//         //       );
//         //     } else if (state is UnAuthenticated || state is AuthError) {
//         //       Navigator.pushNamedAndRemoveUntil(
//         //           context, SignInScreen.route, (route) => false);
//         //       return const SizedBox.shrink();
//         //     } else {
//         //       return const SizedBox.shrink();
//         //     }
//         //   },
//         // ),
//         centerTitle: false,
//       );
//
//   Widget _buildPointsTextSection(User user, num points) {
//     return Row(
//       children: [
//         Text(
//           int.parse(user.address ?? "0") <= 10
//               ? '${user.address ?? "0"} نقاط '
//               : '${user.address ?? "0"} نقطة ',
//           style: TextStyles.caption.copyWith(color: scheme.primary),
//         ),
//         Text('/$points',
//             style: TextStyles.caption.copyWith(
//               color: scheme.primary,
//               fontWeight: FontWeight.w600,
//             ))
//       ],
//     );
//   }
//
//   // Widget _buildPointsTextSection(User user) {
//   //   return BlocConsumer<OrderBloc, OrderState>(
//   //     builder: (context, state) {
//   //       return _buildPointsText(user);
//   //     },
//   //     listener: (context, state) {
//   //       if (state.orderState == OrderStates.loaded) {
//   //         context.read<DiscountBloc>().add(OnPointsRequested(state.orders));
//   //       }
//   //     },
//   //   );
//   // }
//
//   // Widget _buildPointsText(User user) {
//   //   return BlocConsumer<DiscountBloc, DiscountState>(
//   //     builder: (context, state) {
//   //       if (state.discountStates == DiscountStates.loaded) {
//   //         return Text(
//   //           int.parse(user.address!) <= 10
//   //               ? '${user.address!} نقاط '
//   //               : '${user.address} نقطة ',
//   //           style: TextStyles.caption.copyWith(color: scheme.primary),
//   //         );
//   //       } else {
//   //         return Shimmer.fromColors(
//   //           baseColor: Colors.grey.shade300,
//   //           highlightColor: Colors.grey.shade100,
//   //           child: Container(
//   //             decoration: BoxDecoration(
//   //               borderRadius: BorderRadius.circular(50),
//   //               color: Colors.grey,
//   //             ),
//   //             width: 70,
//   //             height: 20,
//   //           ),
//   //         );
//   //       }
//   //     },
//   //     listener: (context, state) {
//   //       if (state.points >= 700 &&
//   //           state.reward?.value == null &&
//   //           state.discountStates == DiscountStates.loaded) {
//   //         Navigator.pushNamedAndRemoveUntil(
//   //             context, WheelScreen.route, (route) => false);
//   //       }
//   //     },
//   //   );
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: cubit,
//       child: Scaffold(
//         extendBody: true,
//         appBar: appBar,
//         bottomNavigationBar: Directionality(
//           textDirection: ui.TextDirection.ltr,
//           child: CircleNavBar(
//
//             activeIcons: const [
//               Icon(
//                 IconlyBold.bag_2,
//                 color: Colors.white,
//               ),
//               Icon(
//                 IconlyBold.home,
//                 color: Colors.white,
//               ),
//               Icon(
//                 IconlyBold.profile,
//                 color: Colors.white,
//               ),
//             ],
//             inactiveIcons: const [
//               Icon(
//                 IconlyLight.bag_2,
//                 color: Colors.white,
//               ),
//               Icon(
//                 IconlyLight.home,
//                 color: Colors.white,
//               ),
//               Icon(
//                 IconlyLight.profile,
//                 color: Colors.white,
//               ),
//             ],
//             color: Theme.of(context).primaryColor,
//             shadowColor: Theme.of(context).primaryColor,
//             height: 60,
//             circleWidth: 60,
//             activeIndex: tabIndex,
//             onTap: (index) {
//               tabIndex = index;
//               pageController.jumpToPage(tabIndex);
//             },
//             elevation: 0,
//           ),
//         ),
//         body: PageView(
//           controller: pageController,
//           onPageChanged: (v) {
//             tabIndex = v;
//           },
//           children: [
//             // HistoryOrderViews(
//             //   jumbToAddOrder: () {
//             //     tabIndex = 1;
//             //     pageController.jumpToPage(tabIndex);
//             //   },
//             //   pagingController: pagingController,
//             // ),
//             const MarketsViews(),
//             const ProfileView(),
//           ],
//         ),
//         floatingActionButton: ValueListenableBuilder(
//           valueListenable: sl<SettingsRepository>().phoneNumber,
//           builder: (context, value, _) {
//             return value != null
//                 ? FloatingActionButton(
//                     onPressed: () {
//                       _makePhoneCall(
//                           sl<SettingsRepository>().phoneNumber.value!);
//                     },
//                     backgroundColor: scheme.primary,
//                     tooltip: 'call_us'.tr(),
//                     enableFeedback: true,
//                     splashColor: Theme.of(context).primaryColor,
//                     child: const Icon(IconlyBroken.call),
//                   )
//                 : const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }
// }
