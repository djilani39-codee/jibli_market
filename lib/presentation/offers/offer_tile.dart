import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:lottie/lottie.dart';
import 'package:market/app/application/location_bloc/location_bloc.dart';
import 'package:market/app/theme/extension.dart';
import '../../../../../app/router.dart';
import '../../../../../models/product.dart';

class OfferTile extends StatelessWidget {
  const OfferTile({super.key, required this.offer});

  final Offer offer;

  _getOfferPercent({required double price, double? discountPrice}) {
    if (discountPrice == null || discountPrice <= 0.0) {
      discountPrice = price;
    }
    return (100 * (price - discountPrice).abs() ~/ discountPrice).toInt();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 5, end: 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: InkWell(
          onTap: () {
            LocationBloc.market = offer.market!;
            context.pushNamed(Routes.offer.name, extra: offer);
            return;
          },
          child: Container(
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    fit: BoxFit.cover,
                    imageUrl: offer.productImage?.url ?? '',
                    height: context.height / 4.5,
                    width: context.width - 20,
                    progressIndicatorBuilder: (context, _, progress) {
                      return Center(
                        child: Lottie.asset('assets/lottie/pizza.json',
                            width: 150, height: 150),
                      );
                    },
                    errorWidget: (context, _, child) {
                      return const Center(
                        child: Icon(
                          IconlyLight.search,
                          color: Colors.red,
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offer.localizedName,
                              style: Theme.of(context).textTheme.bodyLarge,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              offer.market!.marketName(context),
                              style: Theme.of(context).textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                              text: TextSpan(children: [
                            TextSpan(
                              text:
                                  '${(offer.discountPrice?.toInt()).toString()} دج  ',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: Colors.black87),
                            ),
                            TextSpan(
                                text:
                                    ' ${(offer.price?.toInt()).toString()} دج ',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: Colors.black87,
                                        decorationColor: Colors.black87,
                                        decoration: TextDecoration.lineThrough,
                                        decorationThickness: 1)),
                          ])),
                          Text(
                            '${'discount'.tr()} ${_getOfferPercent(price: offer.price!, discountPrice: offer.discountPrice).toString()}%',
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
