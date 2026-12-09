import '../../models/product.dart';

/// Keeps the ids of the products that currently carry a delivery offer.
///
/// The markets endpoint is the only place that exposes the offer's delivery
/// price. The market page loads the same products without that information,
/// so the cart uses this registry to apply the offer no matter how the
/// customer reached the market (offers banner or restaurant icon).
///
/// A delivery offer can be free (delivery price `0`) or a fixed custom price;
/// both are tracked here so the cart can also waive the service fee.
class DeliveryOffers {
  DeliveryOffers._();

  static final Set<String> _ids = <String>{};

  /// Refreshes the registry from the latest offers list.
  static void update(Iterable<Offer> offers) {
    _ids
      ..clear()
      ..addAll(
        offers.where((offer) => offer.hasDeliveryOffer).map((offer) => offer.id),
      );
  }

  /// Whether [id] is one of the current delivery offers.
  static bool isDeliveryOffer(String id) => _ids.contains(id);

  /// Returns the first product id (from [productIds]) that carries a delivery
  /// offer, or `null` when the cart does not contain one.
  static String? offerIdIn(Iterable<String> productIds) {
    for (final id in productIds) {
      if (_ids.contains(id)) {
        return id;
      }
    }
    return null;
  }
}
