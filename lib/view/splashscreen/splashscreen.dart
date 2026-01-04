import 'package:codereview/core/utils/dimension.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Dimension dimension = Dimension(context);
    double scale = dimension.scale;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Lottie.asset('assets/loaders/apploader.json' , height: 100 * scale, width: 100 * scale),)
    );
  }
}
