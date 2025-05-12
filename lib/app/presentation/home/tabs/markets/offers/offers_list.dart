import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/presentation/home/tabs/markets/offers/offer_tile.dart';
import 'package:market/config/theme/extension.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../application/offer_bloc/offer_bloc.dart';
import '../../../../../infrastructure/models/product.dart';

class OffersSlider extends StatefulWidget {
  const OffersSlider({Key? key}) : super(key: key);

  @override
  State<OffersSlider> createState() => _OffersSliderState();
}

class _OffersSliderState extends State<OffersSlider> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfferBloc, OfferState>(
      builder: (context, state) {
        if (state.offerStates == OfferStates.loading) {
          return _loading(context);
        } else if (state.offerStates == OfferStates.loaded) {
          return _loaded(state.products, context);
        } else {
          return const SizedBox();
        }
      },
    );
  }

  _loaded(List<Product> offers, BuildContext context) {
    return offers.isEmpty
        ? const SizedBox.shrink()
        : CarouselSlider(
            options: CarouselOptions(
                enableInfiniteScroll: false,
                enlargeCenterPage: false,
                viewportFraction: 0.94,
                reverse: true,
                height: 265),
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
              margin: const EdgeInsets.only( bottom: 8),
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
