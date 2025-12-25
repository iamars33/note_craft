import 'package:flutter/material.dart';
import 'package:note_craft/core/extensions/context_ext.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({this.color, super.key});
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? context.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
