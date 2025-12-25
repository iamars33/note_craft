import 'package:flutter/material.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/extensions/color_scheme_ext.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/utils/helper.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';

class NoteItem extends StatelessWidget {
  const NoteItem({required this.note, required this.isSelected, super.key});
  final Note note;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    final borderColor = isSelected ? colorScheme.primary : colorScheme.outline;
    final bgColor = isSelected
        ? colorScheme.primaryContainer
        : Colors.transparent;
    return Container(
      padding: EdgeInsets.all(Dimensions.h12),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
        borderRadius: BorderRadius.circular(Dimensions.r15),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomText(
                text: note.title.isEmpty ? 'Untitled' : note.title,
                color: colorScheme.textDark,
                size: Dimensions.f18,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: CustomText(
                  text: note.content,
                  color: colorScheme.textDark,
                  maxLines: 2,
                  overflow: TextOverflow.clip,
                  size: Dimensions.f15,
                ),
              ),
            ],
          ),
          Row(
            children: [
              CustomText(
                text: Helper.formateDate('dd MMM, yyyy', note.updatedAt),
                color: colorScheme.textLight,

                size: Dimensions.f14,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
