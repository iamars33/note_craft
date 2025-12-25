import 'package:flutter/material.dart';

extension DoubleExt on double {
  double validate({double val = 0.0}) {
    return this;
  }

  Widget get h => SizedBox(height: this);
  Widget get w => SizedBox(width: this);
}
