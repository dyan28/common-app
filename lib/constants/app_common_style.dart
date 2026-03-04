import 'package:chat_module/generated/fonts.gen.dart';
import 'package:flutter/material.dart';

class AppCommonStyle {
  AppCommonStyle._();

  //color back
  static const back50 = Color(0xff888888);
  static const back100 = Color(0xff121212);
  static const back40 = Color(0xffA0A0A0);
  static const back70 = Color(0xff595959);
  static const back5 = Color(0xffEDEDED);

  //green
  static const green10 = Color(0xffEFF9EB);
  static const green388A43 = Color(0xff388A43);
  static const green4CBA5B = Color(0xff4CBA5B);

  static const TextStyle textStatus = TextStyle(
    fontSize: 12,
    color: back50,
    letterSpacing: 0.18,
    fontFamily: FontFamily.sFProDisplayRegular,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    color: back100,
    letterSpacing: 0.24,
    fontFamily: FontFamily.sFProDisplayMedium,
  );
  static const TextStyle bodyRegular = TextStyle(
    fontSize: 14,
    color: back40,
    letterSpacing: 0.20,
    fontFamily: FontFamily.sFProDisplayRegular,
  );
}
