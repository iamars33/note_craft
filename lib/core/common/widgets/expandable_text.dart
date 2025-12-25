import 'package:flutter/material.dart';
import 'package:note_craft/core/res/colours.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';

class ExpandableText extends StatefulWidget {
  const ExpandableText({required this.text, this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool expanded = false;
  bool showReadMore = false;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = TextStyle(
      color: Colours.textDark,
      fontSize: Dimensions.f14,
      fontFamily: Fonts.poppins,
    );

    final effectiveStyle = widget.style ?? defaultStyle;

    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(text: widget.text, style: effectiveStyle);

        final textPainter = TextPainter(
          text: textSpan,
          maxLines: expanded ? null : 2,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        showReadMore = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: effectiveStyle,
              maxLines: expanded ? null : 2,
              overflow: TextOverflow.fade,
            ),
            if (showReadMore)
              GestureDetector(
                onTap: () {
                  setState(() {
                    expanded = !expanded;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.only(top: Dimensions.h10),
                  child: Text(
                    'Read more',
                    style: TextStyle(
                      color: Colours.primary,
                      fontSize: Dimensions.f13,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      fontFamily: Fonts.poppins,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
