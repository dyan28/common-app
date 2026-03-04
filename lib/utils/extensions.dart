import 'package:flutter/material.dart';

extension BuildContextX on BuildContext {
  EdgeInsets get padding => MediaQuery.of(this).padding;

  double get screenWidth => MediaQuery.of(this).size.width;

  double get screenHeight => MediaQuery.of(this).size.height;

  double setWith(double width) => screenWidth * width / 375;

  double setHeight(double height) => screenHeight * height / 812;
}

extension StringX on String {
  String get overflow => Characters(this)
      .replaceAll(Characters(''), Characters('\u{200B}'))
      .toString();
}
