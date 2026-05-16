import '../../../../models/address.dart';
import '../../../../models/gift.dart';
import '../../../../models/product_order.dart';

class AddOrderRequest {
  final List<ProductOrder> products;
  final Address? address;
  final double? deliveryFee;
  final Reward? reward;
  final String? note;
  final double? serviceFee;

  AddOrderRequest(
      {required this.products,
      required this.address,
      required this.deliveryFee,
      required this.reward,
      required this.note,
      required this.serviceFee});

  toJSon(){

  }
}
