import 'package:flutter/material.dart';

class UnderlinedText extends StatelessWidget {
  const UnderlinedText({
    required this.text,
    required this.style,
    required this.underlineColor,
    required this.onTap,
    this.underlineHeight,
    this.textDirection = TextDirection.ltr,
    super.key,
  });
  final String text;
  final TextStyle style;
  final double? underlineHeight;
  final Color underlineColor;
  final TextDirection textDirection;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    // Use TextPainter to calculate width
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: textDirection,
    )..layout();

    final double textWidth = textPainter.size.width;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Text(text, style: style),
        ),
        Container(
          width: textWidth,
          height: underlineHeight,
          color: underlineColor,
        ),
      ],
    );
  }
}
