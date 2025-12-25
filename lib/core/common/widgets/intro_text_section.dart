import 'package:flutter/material.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';

class IntroTextSection extends StatelessWidget {
  const IntroTextSection({required this.colorScheme, super.key});

  final ColorScheme colorScheme;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: 'NoteCraft',
          size: Dimensions.f26,
          fontWeight: FontWeight.w600,
          color: colorScheme.primary,
        ),
        Dimensions.h10.h,
        CustomText(
          text:
              'In order to sync your notes to cloud, please sign in or sign up.',
          size: Dimensions.f18,
          fontWeight: FontWeight.w500,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          color: colorScheme.onSurfaceVariant,
        ),
        (Dimensions.h16 * 2).h,
      ],
    );
  }
}
