import 'package:flutter/material.dart';

class TextBase extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final double? letterSpacing;
  final TextOverflow? overflow;
  const TextBase({
    super.key,
    required this.text,
    required this.color,
    required this.fontSize,
    required this.fontWeight,
    this.letterSpacing,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        overflow: overflow ?? TextOverflow.fade,
      ),
    );
  }
}
