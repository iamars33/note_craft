import 'package:flutter/material.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';

class InputField extends StatelessWidget {
  const InputField({
    required this.controller,
    this.filled = false,
    this.obscureText = false,
    this.readOnly = false,
    this.overrideValidator = false,
    this.validator,
    this.fillColor,
    this.suffixIcon,
    this.hintText,
    this.keyboardType,
    this.hintStyle,
    this.onTap,
    this.onChanged,
    this.style,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    super.key,
  });

  final TextEditingController controller;
  final bool filled;
  final bool obscureText;
  final bool readOnly;
  final bool overrideValidator;
  final String? Function(String?)? validator;
  final Color? fillColor;
  final Widget? suffixIcon;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final TextStyle? style;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return TextFormField(
      controller: controller,
      style:
          style ??
          TextStyle(
            fontSize: Dimensions.f15,
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
            fontFamily: Fonts.poppins,
            overflow: TextOverflow.clip,
          ),
      validator: overrideValidator
          ? validator
          : (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required';
              }
              return validator?.call(value);
            },
      onTap: onTap,
      onChanged: onChanged,
      keyboardType: keyboardType,
      obscureText: obscureText,
      readOnly: readOnly,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(Dimensions.h12),
        isDense: true,
        filled: filled,
        fillColor:
            fillColor ??
            colorScheme.surfaceContainerHighest.withValues(alpha: .4),
        suffixIcon: suffixIcon,
        suffixIconConstraints: BoxConstraints(minWidth: 2, minHeight: 2),
        hintText: hintText,
        hintStyle:
            hintStyle ??
            TextStyle(
              fontSize: Dimensions.f14,
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
              fontFamily: Fonts.poppins,
              overflow: TextOverflow.clip,
            ),
        errorStyle: TextStyle(
          color: colorScheme.error,
          fontWeight: FontWeight.bold,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r15),
          borderSide: BorderSide(
            color: colorScheme.outline.withValues(alpha: .8),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r15),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r15),
          borderSide: BorderSide(color: colorScheme.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r15),
          borderSide: BorderSide(color: colorScheme.error, width: 1.2),
        ),
      ),
    );
  }
}
