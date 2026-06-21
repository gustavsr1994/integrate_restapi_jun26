import 'package:flutter/material.dart';

extension ComponentResponsive on BuildContext {
  double get sizeWidth => MediaQuery.sizeOf(this).width;
  double get sizeHeight => MediaQuery.sizeOf(this).height;
  double get scaleWidth => sizeWidth / 360;
  double get scaleHeight => sizeHeight / 360;
}
