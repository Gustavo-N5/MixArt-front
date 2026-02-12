import 'package:mixart_front/core/widgets/text/text_base.dart';
import 'package:flutter/material.dart';

class LinkButton extends StatelessWidget {
  final String label;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final VoidCallback? onTap;
  const LinkButton({
    super.key,
    required this.label,
    required this.color,
    required this.fontSize,
    required this.fontWeight,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: TextBase(
        text: label,
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
