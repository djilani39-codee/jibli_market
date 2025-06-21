import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:market/config/theme/extension.dart';

import '../../../../../config/theme/text_styles.dart';
import '../../../../application/location_bloc/location_bloc.dart';
import '../../../../infrastructure/models/market.dart';
import '../../../market/category/categories_screen.dart';

class MarketTile extends StatelessWidget {
  final Market market;
  final Size itemSize;

  const MarketTile({
    Key? key,
    required this.market,
    required this.itemSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: itemSize.height,
      width: itemSize.width,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLeadingMarketSection(
                context,
                itemSize.height,
              ),
              _buildMarketDetailsSection(context),
            ],
          ).ripple(
            () {
              LocationBloc.market = market;
              return Navigator.pushNamed(context, CategoriesScreen.route,
                  arguments: market);
            },
          ),
          _buildOpeningWidget(
            itemSize.height,
          ),
        ],
      ),
    );
  }

  Widget _buildOpeningWidget(double itemHeight) {
    return Container(
      alignment: Alignment.center,
      height: 40,
      width: 60,
      margin: const EdgeInsets.all(3),
      decoration: BoxDecoration(
          color: market.isOpen() ? Colors.green : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(50)),
      child: Text(
        market.isOpen() ? 'open'.tr() : 'closed'.tr(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildMarketDetailsSection(BuildContext context) {
    return Container(
      width: context.width * 0.5,
      padding: const EdgeInsets.only(right: 5, left: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Text(
            market.marketName(context),
            style: TextStyles.title,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Text(
            market.marketDesc(context),
            style: TextStyles.caption,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Text(
            market.workingTimeString(),
            style: TextStyles.caption.copyWith(color: Colors.grey),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            softWrap: true,
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildLeadingMarketSection(BuildContext context, double itemHeight) {
    return SizedBox(
      height: itemHeight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: itemHeight * 0.75,
            width: itemHeight,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
              image: DecorationImage(
                  image: CachedNetworkImageProvider(market.image!.thumb!),
                  fit: BoxFit.cover),
            ),
          ),
          Container(
            height: itemHeight * 0.25,
            width: itemHeight,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '(4.5)',
                  style: TextStyles.body.copyWith(color: Colors.white),
                ),
                const SizedBox(
                  width: 5,
                ),
                const Icon(
                  Icons.star_outlined,
                  color: Colors.white,
                  size: 14,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
