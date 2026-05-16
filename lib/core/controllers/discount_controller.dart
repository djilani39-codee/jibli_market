import 'package:injectable/injectable.dart' hide Order;
import 'package:market/app/infrastructure/data_sources/local_data_source/discount_local_datasource.dart';
import 'package:market/models/product_order.dart';

import '../../../models/gift.dart';
import '../../../models/order.dart';
import '../../app/locator.dart';

// @lazySingleton
// class DiscountController {
//   DiscountController();
//
//   getPoints(List<OrderM> orders) async {
//     final latestSpinDate = await sl<DiscountLocalDataSource>().getSpinDate();
//     if (latestSpinDate != null) {
//       var formattedDate = DateTime.parse(latestSpinDate);
//       int points = await sl<DiscountLocalDataSource>().getPoints();
//
//       for (var order in orders) {
//         if (order.orderStatus!.status! == 'تم التوصيل' &&
//             order.dateTime!.isAfter(formattedDate)) {
//           points = (points + (order.productOrders!.getTotalPrice() ~/ 10));
//         }
//       }
//       return points;
//     } else {
//       sl<DiscountLocalDataSource>().saveSpinDate(DateTime.now());
//     }
//     return 0;
//   }
//
// }
