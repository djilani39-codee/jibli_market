import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';

import '../../app/locator.dart';
import '../../models/gift.dart';
import '../../models/option.dart';
import '../../models/product.dart';
import '../../models/product_order.dart';
import 'local_data_source.dart';
import 'locale_data_keys.dart';

@LazySingleton()
class CartUtils {
  final LocalDataSource _local = sl<LocalDataSource>();
  static const _key = LocaleDataKeys.cart;

  /* ================= Storage ================= */

  List<ProductOrder> get products {
    final data = _local.getValue(_key, defaultValue: []);
    if (data is List) {
      return data
          .map((e) => ProductOrder.fromJSON(Map<String, dynamic>.from(e)))
          .toList();
    }
    return [];
  }

  Future<void> _save(List<ProductOrder> items) async {
    await _local.setValue(
      _key,
      items.map((e) => e.toJson()).toList(),
    );
  }

  /* ================= Cart Core ================= */

  Future<void> clearCart() async {
    await _local.setValue(_key, []);
  }

  /* ================= Add / Update ================= */

  Future<void> addProduct({
    required Offer product,
    required int quantity,
    required List<Option> options,
  }) async {
    final cart = products;

    /// check market
    if (cart.isNotEmpty &&
        cart.first.product.market?.id != product.market?.id) {
      cart.clear();
    }

    final index = cart.indexWhere((e) => e.product.id == product.id);

    if (index != -1) {
      cart[index] = cart[index].copyWith(
        quantity: cart[index].quantity + quantity,
      );
    } else {
      cart.add(
        ProductOrder(
          id: product.id.toString(),
          product: product,
          quantity: quantity.toDouble(),
          price: (product.discountPrice ?? product.price).toDouble(),
          options: options,
          dateTime: DateTime.now(),
        ),
      );
    }

    await _save(cart);
  }

  Future<void> updateProduct({
    required Offer product,
    required int quantity,
    required List<Option> options,
  }) async {
    final cart = products;

    cart.removeWhere((e) => e.product.id == product.id);

    cart.add(
      ProductOrder(
        id: product.id.toString(),
        product: product,
        quantity: quantity.toDouble(),
        price: (product.discountPrice ?? product.price).toDouble(),
        options: options,
        dateTime: DateTime.now(),
      ),
    );

    await _save(cart);
  }

  /* ================= Remove ================= */

  Future<void> removeProduct(Offer product) async {
    final cart = products;
    cart.removeWhere((e) => e.product.id == product.id);
    await _save(cart);
  }

  /* ================= Quantity ================= */

  Future<void> increaseQuantity(Offer product) async {
    final cart = products;
    final index = cart.indexWhere((e) => e.product.id == product.id);
    if (index == -1) return;

    cart[index] = cart[index].copyWith(
      quantity: cart[index].quantity + 1,
    );

    await _save(cart);
  }

  Future<void> decreaseQuantity(Offer product) async {
    final cart = products;
    final index = cart.indexWhere((e) => e.product.id == product.id);
    if (index == -1) return;

    if (cart[index].quantity <= 1) {
      cart.removeAt(index);
    } else {
      cart[index] = cart[index].copyWith(
        quantity: cart[index].quantity - 1,
      );
    }

    await _save(cart);
  }

  /* ================= Helpers ================= */

  bool isProductInCart(Offer product) {
    return products.any((e) => e.product.id == product.id);
  }

  ProductOrder? getProduct(Offer product) {
    return products.firstWhereOrNull((e) => e.product.id == product.id);
  }

  int get count => products.length;

  bool get isEmpty => products.isEmpty;

  /* ================= Pricing ================= */

  double totalPrice({Reward? reward}) {
    final cart = products;

    double totalProducts = 0;
    double totalOptions = 0;

    for (final p in cart) {
      totalProducts += p.price * p.quantity;
      totalOptions += optionsPrice(p.options) * p.quantity;
    }

    if (reward != null &&
        reward.type == RewardType.discount &&
        reward.value != null &&
        reward.value! > 0) {
      totalProducts = (totalProducts - reward.value!).clamp(0, totalProducts);
    }

    return totalProducts + totalOptions;
  }
  double productsSubtotal() {
    double total = 0;
    for (final p in products) {
      total += p.price * p.quantity;
    }
    return total;
  }

  double productTotalPriceWithOptions(Offer product) {
    final order = getProduct(product);
    if (order == null) return 0;
    return (order.product.price + optionsPrice(order.options)) * order.quantity;
  }
  double optionsPrice(List<Option> options) {
    return options.fold(
      0,
      (sum, o) => sum + o.price,
    );
  }

/* ================= Options ================= */
  double optionPrice(Option option, Offer product) {
    final order = getProduct(product);
    if (order == null) return 0;
    return option.price * (order.quantity);
  }

  Future<void> addOption({
    required Offer product,
    required Option option,
  }) async {
    final cart = products;
    final index = cart.indexWhere((e) => e.product.id == product.id);
    if (index == -1) return;

    final currentOptions = List<Option>.from(cart[index].options);

    // Avoid duplicates
    if (currentOptions.any((o) => o.id == option.id)) return;

    currentOptions.add(option);

    cart[index] = cart[index].copyWith(options: currentOptions);

    await _save(cart);
  }

  Future<void> removeOption({
    required Offer product,
    required Option option,
  }) async {
    final cart = products;
    final index = cart.indexWhere((e) => e.product.id == product.id);
    if (index == -1) return;

    final currentOptions = List<Option>.from(cart[index].options)
      ..removeWhere((o) => o.id == option.id);

    cart[index] = cart[index].copyWith(options: currentOptions);

    await _save(cart);
  }

  Future<void> toggleOption({
    required Offer product,
    required Option option,
  }) async {
    final cart = products;
    final index = cart.indexWhere((e) => e.product.id == product.id);
    if (index == -1) return;

    final currentOptions = List<Option>.from(cart[index].options);
    final exists = currentOptions.any((o) => o.id == option.id);

    if (exists) {
      currentOptions.removeWhere((o) => o.id == option.id);
    } else {
      currentOptions.add(option);
    }

    cart[index] = cart[index].copyWith(options: currentOptions);

    await _save(cart);
  }

  bool isOptionInCart({
    required Offer product,
    required Option option,
  }) {
    final order = getProduct(product);
    if (order == null) return false;
    return order.options.any((o) => o.id == option.id);
  }
}
