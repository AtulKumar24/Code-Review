import 'package:flutter/material.dart';

class Dimension{
  final BuildContext context;
  Dimension(this.context);
  double get width => MediaQuery.of(context).size.width;
  double get height => MediaQuery.of(context).size.height;

  late double scale = width / 428;

  /// Page Padding
  late double horizontalPadding =
      MediaQuery.of(context).size.width * (22 / 428);

  /// Text Size
  late double t40 = MediaQuery.of(context).size.width * (40 / 428);
  late double t24 = MediaQuery.of(context).size.width * (24 / 428);
  late double t22 = MediaQuery.of(context).size.width * (22 / 428);
  late double t20 = MediaQuery.of(context).size.width * (20 / 428);
  late double t28 = MediaQuery.of(context).size.width * (28 / 428);
  late double t18 = MediaQuery.of(context).size.width * (18 / 428);
  late double t16 = MediaQuery.of(context).size.width * (16 / 428);
  late double t14 = MediaQuery.of(context).size.width * (14 / 428);
  late double t12 = MediaQuery.of(context).size.width * (12 / 428);
  late double t10 = MediaQuery.of(context).size.width * (10 / 428);

  /// Font Family
  static const fontFamily = "Afacad";
}