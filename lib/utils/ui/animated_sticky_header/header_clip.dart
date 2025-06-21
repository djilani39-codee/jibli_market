import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:market/app/infrastructure/models/market.dart';
import 'package:shimmer/shimmer.dart';

import 'colors.dart';
import 'custom_shape.dart';

class HeaderClip extends StatelessWidget {
  const HeaderClip({
    Key? key,
    required this.market,
    required this.context,
  }) : super(key: key);

  final Market market;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ClipPath(
      clipper: CustomShape(),
      child: Stack(
        children: [
          Container(
              height: 275,
              color: scheme.primary,
              child: CachedNetworkImage(
                imageUrl: market.image!.url!,
                fit: BoxFit.cover,
                placeholder: (context, _) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      height: 275,
                      color: Colors.grey.shade300,
                    ),
                  );
                },
              )),
          Container(
            height: 275,
            color: scheme.secondary.withOpacity(0.7),
          ),
          Padding(
            padding: EdgeInsets.only(
              top:( MediaQuery.of(context).viewPadding.top + kToolbarHeight) - 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 4.0),
                Text(
                  market.marketName(context),
                  style: textTheme.headlineSmall?.copyWith(
                    color: scheme.surface,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: scheme.surface),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'working_time'.tr(),
                          style: textTheme.bodyMedium
                              ?.copyWith(color: scheme.surface),
                          strutStyle: const StrutStyle(forceStrutHeight: true),
                        ),
                        Text(
                          market.workingTimeString(),
                          style: textTheme.bodyMedium
                              ?.copyWith(color: scheme.surface),
                          strutStyle: const StrutStyle(forceStrutHeight: true),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star_rate_rounded,
                      size: 16,
                      color: scheme.surface,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      "4.5",
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: scheme.surface,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      "(26)",
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.surface,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
