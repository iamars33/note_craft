import 'package:get/get.dart';

class Dimensions {
  static double get screenHeight => Get.height;
  static double get screenWidth => Get.width;

  // Heights
  static double get h8 => screenHeight / 105.5;
  static double get h10 => screenHeight / 84.4;
  static double get h12 => screenHeight / 70.33;
  static double get h13 => screenHeight / 64.9;
  static double get h15 => screenHeight / 56.26;
  static double get h16 => screenHeight / 52.75;
  static double get h18 => screenHeight / 46.88;
  static double get h20 => screenHeight / 42.2;
  static double get h25 => screenHeight / 33.76;
  static double get h30 => screenHeight / 28.13;
  static double get h33 => screenHeight / 25.57;
  static double get h35 => screenHeight / 24.11;
  static double get h45 => screenHeight / 18.76;
  static double get h55 => screenHeight / 15.34;
  static double get h60 => screenHeight / 14.06;
  static double get h62 => screenHeight / 13.61;
  static double get h63 => screenHeight / 13.39;
  static double get h64 => screenHeight / 13.18;
  static double get h65 => screenHeight / 13.98;
  static double get h67 => screenHeight / 12.59;
  static double get h75 => screenHeight / 11.25;
  static double get h85 => screenHeight / 9.92;
  static double get h110 => screenHeight / 7.67;
  static double get h127 => screenHeight / 6.64;
  static double get h195 => screenHeight / 4.32;
  static double get h220 => screenHeight / 3.83;
  static double get h240 => screenHeight / 3.52;
  static double get h250 => screenHeight / 3.37;
  static double get h295 => screenHeight / 2.86;
  static double get h385 => screenHeight / 2.19;

  // Widths
  static double get w8 => screenHeight / 105.5;
  static double get w10 => screenHeight / 84.4;
  static double get w12 => screenHeight / 70.33;
  static double get w13 => screenHeight / 64.9;
  static double get w15 => screenHeight / 56.26;
  static double get w18 => screenHeight / 46.88;
  static double get w20 => screenHeight / 42.2;
  static double get w25 => screenHeight / 33.76;
  static double get w30 => screenHeight / 28.13;
  static double get w33 => screenHeight / 25.57;
  static double get w35 => screenHeight / 24.11;
  static double get w45 => screenHeight / 18.76;
  static double get w55 => screenHeight / 15.34;
  static double get w60 => screenHeight / 14.06;
  static double get w75 => screenHeight / 11.25;
  static double get w85 => screenHeight / 9.92;
  static double get w110 => screenHeight / 7.6;
  static double get w130 => screenHeight / 6.49;
  static double get w140 => screenHeight / 6.02;
  static double get w150 => screenHeight / 5.6;
  static double get w160 => screenHeight / 5.27;
  static double get w170 => screenHeight / 4.9;
  static double get w185 => screenHeight / 4.56;
  static double get w240 => screenHeight / 3.52;
  static double get w250 => screenHeight / 3.37;
  static double get w350 => screenHeight / 2.4;
  static double get w370 => screenHeight / 2.28;

  // Font Sizes
  static double get f13 => screenHeight / 64.92;
  static double get f14 => screenHeight / 60.28;
  static double get f15 => screenHeight / 56.26;
  static double get f16 => screenHeight / 52.75;
  static double get f17 => screenHeight / 49.64;
  static double get f18 => screenHeight / 46.88;
  static double get f20 => screenHeight / 42.2;
  static double get f22 => screenHeight / 38.36;
  static double get f24 => screenHeight / 35.16;
  static double get f26 => screenHeight / 32.46;

  // Radius
  static double get r10 => screenHeight / 84.4;
  static double get r12 => screenHeight / 70.33;
  static double get r13 => screenHeight / 64.9;
  static double get r14 => screenHeight / 60.2;
  static double get r15 => screenHeight / 56.27;
  static double get r16 => screenHeight / 52.75;
  static double get r20 => screenHeight / 42.2;
  static double get r30 => screenHeight / 28.13;

  // Icon Sizes
  static double get icon13 => screenHeight / 64.92;
  static double get icon15 => screenHeight / 56.26;
  static double get icon16 => screenHeight / 52.75;
  static double get icon18 => screenHeight / 46.88;
  static double get icon20 => screenHeight / 42.2;
  static double get icon24 => screenHeight / 35.17;
  static double get icon28 => screenHeight / 30.14;

  // iPad Detection
  static bool get iPadHeight => screenHeight >= 1366.0;
  static bool get iPadWidth => screenWidth >= 1024.0;
}
