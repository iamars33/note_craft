import 'package:flutter/material.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';

class CoreUtils {
  const CoreUtils._();

  static void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: CustomText(
            text: message,
            color: context.colorScheme.onPrimary,
            size: Dimensions.f15,
            overflow: TextOverflow.clip,
            fontWeight: FontWeight.bold,
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: context.colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimensions.r10),
          ),
          margin: EdgeInsets.all(Dimensions.h10),
        ),
      );
  }
}
