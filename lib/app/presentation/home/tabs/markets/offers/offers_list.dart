import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/presentation/home/tabs/markets/offers/offer_tile.dart';
import 'package:market/config/theme/extension.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../application/offer_bloc/offer_bloc.dart';
import '../../../../../infrastructure/models/product.dart';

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
              viewportFraction:1,
              reverse: true,
              height: 265,
            ),
            items: offers
                .map(
                  (e) => OfferTile(offer: e),
                )
                .toList());
  }

  _error() {
    return const Center(
      child: Text('err'),
    );
  }

  _loading(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              width: context.width,
              margin: const EdgeInsets.only(bottom: 8),
              color: Colors.grey,
            ),
            CarouselSlider(
                options: CarouselOptions(
                    enableInfiniteScroll: false,
                    enlargeCenterPage: false,
                    viewportFraction: 0.95,
                    reverse: true,
                    height: 265),
                items: const [
                  Card(
                    color: Colors.green,
                    child: SizedBox(
                      height: 250,
                      width: double.infinity,
                    ),
                  )
                ]),
          ],
        ));
  }
}
