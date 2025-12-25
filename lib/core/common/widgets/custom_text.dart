import 'package:flutter/material.dart';
import 'package:note_craft/core/extensions/color_scheme_ext.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    required this.text,
    this.color,
    this.size,
    this.fontWeight,
    this.overflow = TextOverflow.ellipsis,
    this.textAlign = TextAlign.left,
    this.height,
    this.fontStyle,
    this.decoration,
    this.decorationColor,
    this.decorationThickness,
    this.textDirection,
    this.maxLines,
    super.key,
  });
  final String text;
  final Color? color;
  final double? size;
  final FontWeight? fontWeight;
  final TextOverflow overflow;
  final TextAlign textAlign;
  final double? height;
  final FontStyle? fontStyle;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final double? decorationThickness;
  final TextDirection? textDirection;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Text(
      text,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      textAlign: textAlign,
      textDirection: textDirection ?? TextDirection.ltr,
      maxLines: maxLines,
      style: TextStyle(
        color: color ?? colorScheme.textDark,
        fontSize: size ?? Dimensions.f20,
        fontWeight: fontWeight ?? FontWeight.normal,
        height: height,
        fontStyle: fontStyle,
        fontFamily: Fonts.poppins,
        decoration: decoration,
        decorationColor: decorationColor,
        letterSpacing: -0.2,
        decorationThickness: decorationThickness,
      ),
    );
  }
}
