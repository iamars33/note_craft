import 'package:flutter/material.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';

class RoundedButton extends StatelessWidget {
  const RoundedButton({
    required this.child,
    required this.onPressed,
    this.titleColor,
    this.btnColor,
    this.padding,
    super.key,
  });

  final Widget child;
  final void Function()? onPressed;
  final Color? titleColor;
  final Color? btnColor;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: padding ?? EdgeInsets.all(Dimensions.h16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.r15),
        ),
        backgroundColor: btnColor ?? colorScheme.primary,
        foregroundColor: titleColor ?? colorScheme.onPrimary,
        shadowColor: colorScheme.shadow,
        elevation: 2,
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
