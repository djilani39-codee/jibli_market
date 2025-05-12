import 'package:flutter/material.dart';
import 'package:market/config/theme/extension.dart';
import 'package:market/config/theme/text_styles.dart';
import 'package:market/utils/ui/animated_sticky_header/colors.dart';

class MButton extends StatelessWidget {
  final Function onTap;
  final Widget? leading;
  final String text;
  final bool bordered;
  final bool activated;
  final double? width;

  const MButton({
    Key? key,
    required this.onTap,
    this.leading,
    required this.text,
    this.bordered = false,
    this.activated = true,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: activated ? () => onTap() : null,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(context.width - 20, 50), backgroundColor: bordered
            ? Colors.white
            : Theme.of(context).primaryColor,
        side: bordered ? BorderSide(color: scheme.primary, width: 1) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leading ?? const SizedBox.shrink(),
          SizedBox(width: leading != null ? 10 : 0),
          Text(text,
              style: TextStyles.body.copyWith(
                color: bordered ? scheme.primary : Colors.white,
                fontWeight: FontWeight.w700,
              )),
        ],
      ),
    );
  }
}
