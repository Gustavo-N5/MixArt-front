import 'package:mixart_front/core/widgets/text/text_base.dart';
import 'package:flutter/material.dart';

class InputBase extends StatelessWidget {
  static const Color _defaultBorderColor = Color(0xFFCDD1D6);

  final TextEditingController controller;
  final String? label;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final String? hintText;
  final bool? obscureText;
  final void Function()? onTap;
  const InputBase({
    super.key,
    required this.controller,
    this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.hintText,
    this.obscureText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: TextBase(
              text: label!,
              color: Color(0xFF757A80),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),

        TextFormField(
          controller: controller,
          readOnly: onTap != null,
          onTap: onTap,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUnfocus,
          obscureText: obscureText ?? false,
          decoration: InputDecoration(
            isDense: true,
            hintText: hintText,
            hintStyle: TextStyle(
              color: Color(0xFF757A80),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            errorBorder: border(color: Color(0xFF757A80)),
            focusedErrorBorder: border(color: Color(0xFF757A80)),
            enabledBorder: border(),
            focusedBorder: border(),
            disabledBorder: border(),
            border: border(),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 8, right: 2),
              child: prefixIcon,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            suffixIcon: Padding(
              padding: const EdgeInsets.only(left: 2, right: 2),
              child: suffixIcon,
            ),
            suffixIconConstraints: const BoxConstraints(maxHeight: 38),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder border({
    Color color = _defaultBorderColor,
    double borderRadius = 10,
  }) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color, width: 1.5),
      borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
    );
  }
}
