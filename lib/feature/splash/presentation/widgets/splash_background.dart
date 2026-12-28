import 'package:flutter/material.dart';

import '../../../../core/theme/app_color.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({required this.scale, super.key});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final brown = AppColors.onWarning;

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/splash_background.png',
          fit: BoxFit.cover,
          alignment: const Alignment(0.5, 0),
          filterQuality: FilterQuality.high,
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 150 * scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [brown.withAlpha(0xB3), brown.withAlpha(0)],
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 480 * scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  brown.withAlpha(0),
                  brown.withAlpha(0xBF),
                  brown.withAlpha(0xEB),
                ],
                stops: const [0, 0.6, 1],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
