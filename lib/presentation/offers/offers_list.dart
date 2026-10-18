import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/theme/extension.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../models/product.dart';
import 'offer_tile.dart';

class OffersSlider extends StatefulWidget {
  const OffersSlider({
    Key? key,
    required this.offers,
  }) : super(key: key);
  final List<Offer> offers;

  @override
  State<OffersSlider> createState() => _OffersSliderState();
}

class _OffersSliderState extends State<OffersSlider> {
  @override
  Widget build(BuildContext context) {
    return _loaded(widget.offers, context);
  }

  _loaded(List<Offer> offers, BuildContext context) {
    return offers.isEmpty
        ? const SizedBox.shrink()
        : CarouselSlider(
            options: CarouselOptions(
              enableInfiniteScroll: false,
              enlargeCenterPage: false,
              viewportFraction: 1,
              reverse: true,
              height: 265,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 5),
            ),
            items: offers.map((e) => OfferTile(offer: e)).toList(),
          );
  }
}
