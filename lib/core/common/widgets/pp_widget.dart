import 'package:flutter/material.dart';
import 'package:note_craft/core/res/colours.dart';

class PpWidget extends StatelessWidget {
  const PpWidget({
    required this.image,
    required this.h,
    required this.w,
    super.key,
  });
  final String image;
  final double h;
  final double w;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colours.primary),
      ),
      child: ClipOval(child: Image.network(image, fit: BoxFit.cover)),
    );
  }
}
