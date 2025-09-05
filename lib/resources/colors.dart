import 'package:flutter/material.dart';

class AppColor {

  static const Color secondaryColor = Color.fromRGBO(255, 178, 122, 1);
  static const Color mainColor = Color.fromRGBO(29, 147, 255, 1);
  static const Color mainColorLight = Color.fromRGBO(116, 180, 218, 1);
  static const Color mainColorLight0_3 = Color.fromRGBO(116, 180, 218, 0.39);
  static const Color mainColorLight0_8 = Color.fromRGBO(116, 180, 218, 0.85);
  static const Color mainColorSec = Color.fromRGBO(16, 54, 125, 1);
  static const Color mainColorSec0_3 = Color.fromRGBO(16, 54, 125, 0.37);
  static const Color unselectedButtonColor = Color.fromRGBO(181, 181, 181, 1);
  static const Color unloadButtonColor = Color.fromRGBO(238, 238, 238, 1.0);
  static const Color mainTextColor = Color.fromRGBO(29, 26, 25, 1);
  static const Color secondaryTextColor = Color.fromRGBO(248, 248, 248, 1);
  static const Color secondaryBackColor = Color.fromRGBO(248, 248, 248, 0.95);
  static const Color mainBackground = Colors.white;

  static const buttonUnavailable = Color.fromRGBO(255, 178, 122, 1);


  static const LinearGradient skeletonGradientLiner = LinearGradient(
    colors: [
      Color.fromRGBO(239, 239, 239, 1),
      Color.fromRGBO(230, 230, 230, 1),
      Color.fromRGBO(211, 211, 211, 1)
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );


}
