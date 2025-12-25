import 'package:flutter/material.dart';
import 'package:note_craft/core/common/widgets/input_field.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';

class TitledInputField extends StatelessWidget {
  const TitledInputField({
    required this.controller,
    required this.title,
    required this.overrideValidator,
    required this.keyboardType,
    required this.onChanged,
    this.hintText,
    this.hintStyle,
    this.suffixIcon,
    this.readOnly = false,
    this.required = true,
    this.obscureText = false,
    this.validator,
    this.filled = false,
    this.fillColor,
    this.minLines,
    this.style,
    this.titleStyle,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    super.key,
  });

  final TextEditingController controller;
  final String title;
  final String? hintText;
  final TextStyle? hintStyle;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool required;
  final bool obscureText;
  final bool overrideValidator;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool filled;
  final Color? fillColor;
  final int? minLines;
  final TextStyle? style;
  final TextStyle? titleStyle;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                text: title,
                style:
                    titleStyle ??
                    TextStyle(
                      fontSize: Dimensions.f16,
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w500,
                      fontFamily: Fonts.poppins,
                    ),
                children: !required
                    ? null
                    : [
                        TextSpan(
                          text: ' *',
                          style: TextStyle(
                            color: colorScheme.error,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
              ),
            ),
            // if (suffixIcon != null) suffixIcon!,
          ],
        ),
        Dimensions.h8.h,
        InputField(
          controller: controller,
          hintText: hintText ?? 'Enter $title',
          hintStyle: hintStyle,
          style: style,
          overrideValidator: overrideValidator,
          obscureText: obscureText,
          filled: filled,
          fillColor: fillColor,
          readOnly: readOnly,
          validator: validator,
          // (value) {
          //   if (!required) return null;
          //   if (value == null || value.isEmpty) {
          //     return 'This field is required';
          //   }
          //   return null;
          // },
          keyboardType: keyboardType,
          suffixIcon: suffixIcon,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
