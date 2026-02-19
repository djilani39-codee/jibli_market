// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:market/app/application/market_categories_bloc/market_category_bloc.dart';
// import 'package:market/config/theme/extension.dart';
//
// import '../../../../infrastructure/models/market_category.dart';
// import '../markets/market_tile.dart';
//
// class MarketCategoriesTab extends StatefulWidget {
//   const MarketCategoriesTab({Key? key}) : super(key: key);
//
//   @override
//   State<MarketCategoriesTab> createState() => _MarketCategoriesTabState();
// }
//
// class _MarketCategoriesTabState extends State<MarketCategoriesTab>
//     with SingleTickerProviderStateMixin {
//
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<MarketCategoryBloc, MarketCategoryState>(
//       builder: (context, state) {
//         if (state.status == MarketCategoryStatus.loading) {
//           return _buildLoadingWidget();
//         } else if (state.status == MarketCategoryStatus.error) {
//           return _buildErrorWidget();
//         } else {
//           return _buildCategoriesList(
//             state.categories,
//           );
//         }
//       },
//     );
//   }
//
//   Widget _buildLoadingWidget() {
//     return const CircularProgressIndicator();
//   }
//
//   Widget _buildErrorWidget() {
//     return const CircularProgressIndicator();
//   }
//
//   Widget _buildCategoriesList(List<MarketCategory> categories) {
//     _tabBarController = TabController(length: categories.length, vsync: this);
//     return DefaultTabController(
//         length: categories.length,
//         child: Scaffold(
//           appBar: AppBar(
//             flexibleSpace: Stack(
//               children: [
//                 Container(
//                   margin: const EdgeInsets.all(3),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(5),
//                       image: DecorationImage(
//                           fit: BoxFit.cover,
//                           image: CachedNetworkImageProvider(imageUrl))),
//                 ),
//                 Container(
//                   margin: const EdgeInsets.all(3),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(5),
//                       gradient: const LinearGradient(
//                         colors: [Colors.black87, Colors.black26],
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                       )),
//                 )
//               ],
//             ),
//             bottom: TabBar(
//               indicatorColor: Theme.of(context).primaryColor,
//               indicatorSize: TabBarIndicatorSize.label,
//               indicatorWeight: 3,
//               indicatorPadding: const EdgeInsets.symmetric(horizontal: 20),
//               controller: _tabBarController,
//               isScrollable: true,
//               labelStyle: const TextStyle(
//                 fontSize: 30,
//                 fontFamily: 'Cairo',
//                 fontWeight: FontWeight.w800,
//               ),
//               unselectedLabelStyle: const TextStyle(
//                 fontSize: 16.5,
//                 fontFamily: 'Cairo',
//                 fontWeight: FontWeight.w500,
//               ),
//               tabs: categories
//                   .map((e) => Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       child: Tab(
//                         child: Text(
//                           e.name_tr(context),
//                         ),
//                       )))
//                   .toList(),
//             ),
//           ),
//           body: TabBarView(
//               controller: _tabBarController,
//               children: categories
//                   .map((e) => ListView.builder(
//                       itemCount: e.markets!.length,
//                       itemBuilder: (context, index) {
//                         var market = e.markets![index];
//                         return MarketTile(
//                           market: market,
//                           itemSize: Size(
//                             context.width,
//                             context.height / 9,
//                           ),
//                         );
//                       }))
//                   .toList()),
//         ));
//   }
//
//
// }
