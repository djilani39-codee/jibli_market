import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/data_sources/remote_data_source/address_remote_datasource.dart';
import 'package:market/app/infrastructure/models/user.dart';

import '../../../models/address.dart';
import '../../../models/failure.dart';
import '../../../models/gift.dart';
import '../../../models/order.dart'as order;
import '../../../models/order_status.dart';
import '../../../models/payment.dart';
import '../../../models/product_order.dart';
import '../../../models/user.dart';
import '../../locator.dart';
import '../data_sources/local_data_source/auth_local_datasource.dart';
import '../data_sources/remote_data_source/order_remote_datasource.dart';

// @lazySingleton
class OrderRepository {
  final AuthLocalDataSource _authLocalDataSource;
  final OrderRemoteDataSource _orderRemoteDataSource;

  const OrderRepository(
    this._authLocalDataSource,
    this._orderRemoteDataSource,
  );

  Future<Either<Failure, order.OrderResponse>> getOrders(int page) async {
    final currentUser = await _authLocalDataSource.getSignedUser();
    try {
      final orders =
          await _orderRemoteDataSource.getOrders(currentUser, page: page);
      return Right(orders);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, int>> addOrder({
    required List<ProductOrder> products,
    required Address address,
    required double deliveryFee,
    Reward? reward,
    String? note,
    required double serviceFee,
  }) async {
    late User currentUser;
    late Address currentAddress;
    late List<OrderStatus> orderStatus;
    try {
      currentUser = await _authLocalDataSource.getSignedUser();
    } catch (e) {
      return Left(Failure('user not found ,please log in again'));
    }
    try {
      currentAddress = await sl<AddressRemoteDataSource>()
          .addAddress(address: address, user: currentUser);
    } catch (e) {
      return Left(Failure('address error, try again'));
    }

    try {
      orderStatus = await _orderRemoteDataSource.getOrderStatus(currentUser);
    } catch (e) {
      return Left(Failure('Server error, try again'));
    }
    final Payment payment = Payment('Cash on Delivery');

    final newOrder = order.Order();
    newOrder.dateTime = DateTime.now();
    newOrder.clientHint = note;
    newOrder.productOrders = products;
    newOrder.orderStatus = orderStatus[0];
    newOrder.user = currentUser;
    newOrder.deliveryAddress = currentAddress;
    newOrder.active = false;
    if (reward != null && reward.value != null) {
      reward.value == 1000
          ? newOrder.hint = 'توصيل مجاني'
          : newOrder.hint = '${reward.value.toString()}  تخفيض بقيمة ';
    } else {
      newOrder.hint = '';
    }
    newOrder.payment = payment;
    newOrder.deliveryFee = deliveryFee;
    newOrder.serviceFee = serviceFee;

    final result = await _orderRemoteDataSource.addOrder(
      order: newOrder,
      user: currentUser,
    );
    if (result == 200) {
      return Right(result);
    } else {
      return Left(Failure(result.toString()));
    }
  }
}
