import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:market/app/theme.dart';
import 'package:market/app/theme/extension.dart';
import 'package:market/core/constants/ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../app/application/location_bloc/location_bloc.dart';
import '../../../app/router.dart';
import '../../../app/theme/text_styles.dart';
import '../../../models/market.dart';

// class MarketItem extends StatelessWidget {
//   final Market market;
//
//   const MarketItem({
//     super.key,
//     required this.market,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         LocationBloc.market = market;
//         context.pushNamed(Routes.categories.name, extra: market);
//       },
//       borderRadius: BorderRadius.circular(16.r),
//       child: Ink(
//         // height: 120.h,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16.r),
//         ),
//         child: Row(
//           children: [
//             // Image Section with Rating Badge
//             _buildImageSection(),
//             Gap(10),
//             Expanded(
//               child: Padding(
//                 padding:
//                     kPadding.copyWith(top: 5, bottom: 5, right: 0, left: 0),
//                 child: Column(
//                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       market.marketName(context),
//                       style: TextStyles.title.copyWith(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.bold,
//                           color: AppTheme.textBlack),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//
//                     Gap(4),
//
//                     // Market Description
//                     Text(
//                       market.marketDesc(context),
//                       style: TextStyles.caption.copyWith(
//                         fontSize: 13.sp,
//                         color: Colors.grey[600],
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//
//                     SizedBox(height: 8.h),
//
//                     // Bottom Row: Working Hours & Status
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         // Working Hours with Icon
//                         Expanded(
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.access_time_rounded,
//                                 size: 14.sp,
//                                 color: Colors.grey[500],
//                               ),
//                               SizedBox(width: 4.w),
//                               Expanded(
//                                 child: Text(
//                                   market.workingTimeText,
//                                   style: TextStyles.caption.copyWith(
//                                     fontSize: 12.sp,
//                                     color: Colors.grey[500],
//                                   ),
//                                   overflow: TextOverflow.ellipsis,
//                                   maxLines: 1,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         SizedBox(width: 8.w),
//
//                         // Open/Closed Status Badge
//                         _buildStatusBadge(),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildImageSection() {
//     return Container(
//       width: 110.w,
//       height: 120.h,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(8.r),
//           bottomLeft: Radius.circular(8.r),
//         ),
//       ),
//       child: Stack(
//         children: [
//           // Market Image
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: CachedNetworkImage(
//               imageUrl: market.image.thumb,
//               width: 110.w,
//               height: 120.h,
//               fit: BoxFit.cover,
//               placeholder: (context, url) => Skeletonizer(
//                   child: Bone(
//                 width: 110.w,
//                 height: 120.h,
//                 borderRadius: BorderRadius.circular(16.r),
//               )),
//               errorWidget: (context, url, error) => Container(
//                 color: Colors.grey[200],
//                 child: Icon(
//                   Icons.store_rounded,
//                   size: 40.sp,
//                   color: Colors.grey[400],
//                 ),
//               ),
//             ),
//           ),
//
//           // Rating Badge - Positioned at Bottom
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: EdgeInsets.symmetric(vertical: 6.h),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.black.withOpacity(0.0),
//                     Colors.black.withOpacity(0.7),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(16.r),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.star_rounded,
//                     color: Colors.amber,
//                     size: 16.sp,
//                   ),
//                   SizedBox(width: 4.w),
//                   Text(
//                     '4.5',
//                     style: TextStyles.body.copyWith(
//                       color: Colors.white,
//                       fontSize: 13.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatusBadge() {
//     final isOpen = market.isOpenNow;
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
//       decoration: BoxDecoration(
//         color: isOpen
//             ? Colors.green.withOpacity(0.15)
//             : Colors.grey.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(20.r),
//         border: Border.all(
//           color: isOpen ? Colors.green : Colors.grey,
//           width: 1,
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 6.w,
//             height: 6.w,
//             decoration: BoxDecoration(
//               color: isOpen ? Colors.green : Colors.grey,
//               shape: BoxShape.circle,
//             ),
//           ),
//           SizedBox(width: 4.w),
//           Text(
//             isOpen ? 'open'.tr() : 'closed'.tr(),
//             style: TextStyle(
//               color: isOpen ? Colors.green[700] : Colors.grey[700],
//               fontSize: 11.sp,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class MarketItem extends StatelessWidget {
  final Market market;

  const MarketItem({
    super.key,
    required this.market,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(
          Routes.categories.name,
          extra: market,
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 100,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CachedNetworkImage(
                            imageUrl: market.image.thumb,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Skeletonizer(
                                child: Bone(
                              borderRadius: BorderRadius.circular(10),
                            )),
                            errorWidget: (context, url, error) => Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.store_rounded,
                                size: 40.sp,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            left: 0,
                            bottom: 0,
                            child: ClipRect(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 8,
                                  sigmaY: 8,
                                ),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  color: Colors.black.withOpacity(0.15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '(4.5)',
                                        style: TextStyles.body.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      const Icon(
                                        Icons.star_outlined,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          market.marketName(context),
                          style: TextStyles.title,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          market.marketDesc(context),
                          style: TextStyles.caption,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          market.workingTimeText,
                          style: TextStyles.caption.copyWith(
                            color: Colors.grey,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            alignment: Alignment.center,
            height: 40,
            width: 60,
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: market.isOpenNow ? Colors.green : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              market.isOpenNow ? 'open'.tr() : 'closed'.tr(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
