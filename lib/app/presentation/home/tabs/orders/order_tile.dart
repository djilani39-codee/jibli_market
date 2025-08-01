import 'package:easy_localization/easy_localization.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';
import 'package:market/utils/ui/dotted_line.dart';

import '../../../../../utils/ui/ticket_clipper.dart';
import '../../../../infrastructure/models/option.dart';
import '../../../../infrastructure/models/order.dart';
import '../../../../infrastructure/models/product_order.dart';

class OrderTile extends StatefulWidget {
  const OrderTile({
    Key? key,
    required this.order,
  }) : super(key: key);

  final Order order;

  @override
  State<OrderTile> createState() => _OrderTileState();
}

class _OrderTileState extends State<OrderTile> {
  late ExpandableController _controller;

  @override
  void initState() {
    _controller = ExpandableController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  TextStyle get textStyle =>
      Theme
          .of(context)
          .textTheme
          .bodyMedium!
          .copyWith(color: Colors.white);

  @override
  Widget build(BuildContext context) {
    final status = widget.order.orderStatus!.status!;
    return GestureDetector(
      onTap: () {
        setState(() {
          _controller.toggle();
        });
      },
      child: ClipPath(
        clipper: TicketClipper(),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: ExpandablePanel(
            theme: const ExpandableThemeData(iconColor: Colors.white),
            controller: _controller,
            header: Padding(
              padding: const EdgeInsets.only(top: 11.0),
              child: Text(
                '${'order_number'.tr()} ${widget.order.id!.toString()}',
                style: textStyle,
              ),
            ),
            collapsed: Container(
              child: header(context, status),
              padding: const EdgeInsets.all(5),
              width: context.width - 20,
            ),
            expanded: Container(
              padding: const EdgeInsets.all(5),
              width: context.width - 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  header(context, status),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'order_state'.tr(),
                        style: textStyle,
                      ),
                      Text(
                        widget.order.orderStatus!.status!.tr(),
                        style: textStyle,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _Step(
                          isActive: status == 'طلب وارد' ? true : false,
                          status: status,
                        ),
                        const Flexible(
                            child: Divider(color: Colors.white, thickness: 3)),
                        _Step(
                          isActive: status == 'قيد التحضير' ? true : false,
                          status: status,
                        ),
                        const Flexible(
                            child: Divider(color: Colors.white, thickness: 3)),
                        _Step(
                          isActive: status == 'جاهز' ? true : false,
                          status: status,
                        ),
                        const Flexible(
                            child: Divider(color: Colors.white, thickness: 3)),
                        _Step(
                          isActive: status == 'في الطريق' ? true : false,
                          status: status,
                        ),
                        const Flexible(
                            child: Divider(color: Colors.white, thickness: 3)),
                        _Step(
                          isActive: status == 'تم التوصيل' ? true : false,
                          status: status,
                        ),
                      ],
                    ),
                  ),
                  // Directionality(
                  //   textDirection: TextDirection.rtl,
                  //   child: Theme(
                  //     data: ThemeData(
                  //       primaryColor: scheme.primary,
                  //       canvasColor: scheme.primary,
                  //       colorScheme: Theme.of(context)
                  //           .colorScheme
                  //           .copyWith(primary: getBoxColor(status)),
                  //     ),
                  //     child: Stepper(
                  //       physics: const NeverScrollableScrollPhysics(),
                  //       currentStep: 4,
                  //       type: StepperType.vertical,
                  //       controlsBuilder: (context, _) {
                  //         return const SizedBox();
                  //       },
                  //       steps: [
                  //         Step(
                  //             title: Text('طلب وارد', style: textStyle),
                  //             isActive: status == 'طلب وارد' ? true : false,
                  //             state: status == 'طلب وارد'
                  //                 ? StepState.complete
                  //                 : StepState.indexed,
                  //             content: const SizedBox.shrink()),
                  //         Step(
                  //             title: Text('قيد التحضير', style: textStyle),
                  //             state: status == 'قيد التحضير'
                  //                 ? StepState.complete
                  //                 : StepState.indexed,
                  //             content: const SizedBox.shrink(),
                  //             isActive: status == 'قيد التحضير' ? true : false),
                  //         Step(
                  //           title: Text('جاهز', style: textStyle),
                  //           state: status == 'جاهز'
                  //               ? StepState.complete
                  //               : StepState.indexed,
                  //           content: const SizedBox.shrink(),
                  //           isActive: status == 'جاهز' ? true : false,
                  //         ),
                  //         Step(
                  //           title: Text('في الطريق', style: textStyle),
                  //           content: const SizedBox.shrink(),
                  //           state: status == 'في الطريق'
                  //               ? StepState.complete
                  //               : StepState.indexed,
                  //           isActive: status == 'في الطريق' ? true : false,
                  //         ),
                  //         Step(
                  //           title: Text('تم التوصيل', style: textStyle),
                  //           content: const SizedBox.shrink(),
                  //           state: status == 'تم التوصيل'
                  //               ? StepState.complete
                  //               : StepState.indexed,
                  //           isActive: status == 'تم التوصيل' ? true : false,
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  int _getTotalPrice(List productOrders) {
    double total = 0.0;
    for (ProductOrder product in productOrders) {
      total = total +
          ((product.price! + _getOptionsPrice(product.options!)) *
              product.quantity!);
    }
    return total.toInt();
  }

  int _getOptionsPrice(List<Option> options) {
    int total = 0;
    for (var option in options) {
      total = total + (option.price!).toInt();
    }
    return total;
  }

  header(BuildContext context, String status) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const DottedLine(
          dashColor: Colors.white,
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'order_date'.tr(context:  context),
              style: textStyle,
            ),
            Text(
              widget.order.date ?? '',
              style: textStyle,
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'order_time'.tr(context:  context),
              style: textStyle,
            ),
            Text(
              widget.order.time?.replaceRange(0, 3, "") ?? '',
              style: textStyle,
            ),
          ],
        ),
        if (widget.order.serviceFee != null &&
            ((widget.order.serviceFee ?? 0) > 0)) ...[
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'service_fee'.tr(context:  context),
                style: textStyle,
              ),
              Text(
                '${(widget.order.serviceFee!.toInt()).toString()} دج ',
                style: textStyle,
              ),
            ],
          ),
        ],
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'total_amount'.tr(context:  context),
              style: textStyle,
            ),
            Text(
              '${(widget.order.total ?? 0)} دج ',
              style: textStyle,
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }

  String _getDateString(DateTime? dateTime) {
    return '${dateTime?.hour}:${dateTime?.minute} - ${dateTime?.year}/${dateTime
        ?.month}/${dateTime?.day}';
  }
}

class _Step extends StatelessWidget {
  final bool isActive;
  final String status;

  const _Step({
    Key? key,
    this.isActive = false,
    required this.status,
  }) : super(key: key);

  Color boxColor(String status) {
    switch (status) {
      case 'طلب وارد':
        return Colors.grey;
      case 'قيد التحضير':
        return Colors.grey;
      case 'جاهز':
        return Colors.orange;
      case 'في الطريق':
        return Colors.orange;
      case 'تم التوصيل':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          children: [
            Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? boxColor(status) : Colors.white,
              ),
              child: isActive
                  ? const Icon(Icons.check, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}
