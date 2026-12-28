import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/style.dart';

class SplashBranding extends StatelessWidget {
  const SplashBranding({
    required this.scale,
    required this.fadeAnimation,
    super.key,
  });

  final double scale;
  final Animation<double> fadeAnimation;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final logoSize = 96 * scale;
    final nameStyle = AppTextStyles.style60SemiBoldOnImage.copyWith(
      color: themeColors.onImage,
      fontSize: 60 * scale,
      letterSpacing: -3 * scale,
    );
    final taglineStyle = AppTextStyles.style14Regular.copyWith(
      color: themeColors.onImageSecondary,
      fontSize: 14 * scale,
    );

    return SafeArea(
      minimum: EdgeInsets.only(bottom: 72 * scale),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: FadeTransition(
          opacity: fadeAnimation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: logoSize,
                height: logoSize,
                child: CustomPaint(
                  painter: _ZeinaLogoPainter(color: themeColors.onImage),
                ),
              ),
              SizedBox(height: 4 * scale),
              Text('zeina', style: nameStyle),
              SizedBox(height: 4 * scale),
              Text(
                'Jewelry, bags and everyday style',
                style: taglineStyle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ZeinaLogoPainter extends CustomPainter {
  const _ZeinaLogoPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 96, size.height / 96);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawPath(_buildHandle(), paint);
    canvas.drawPath(_buildBag(), paint);
  }

  Path _buildHandle() {
    return Path()
      ..moveTo(25.6, 35.2)
      ..cubicTo(25.6, 29.2592, 27.96, 23.5616, 32.1608, 19.3608)
      ..cubicTo(36.3616, 15.16, 42.0592, 12.8, 48, 12.8)
      ..cubicTo(53.9408, 12.8, 59.6384, 15.16, 63.8392, 19.3608)
      ..cubicTo(68.04, 23.5616, 70.4, 29.2592, 70.4, 35.2)
      ..lineTo(64, 35.2)
      ..cubicTo(64, 30.9565, 62.3143, 26.8869, 59.3137, 23.8863)
      ..cubicTo(56.3131, 20.8857, 52.2435, 19.2, 48, 19.2)
      ..cubicTo(43.7565, 19.2, 39.6869, 20.8857, 36.6863, 23.8863)
      ..cubicTo(33.6857, 26.8869, 32, 30.9565, 32, 35.2)
      ..close();
  }

  Path _buildBag() {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..moveTo(25.6, 35.2)
      ..lineTo(22.4, 35.2)
      ..cubicTo(20.2783, 35.2, 18.2434, 36.0429, 16.7431, 37.5431)
      ..cubicTo(15.2429, 39.0434, 14.4, 41.0783, 14.4, 43.2)
      ..lineTo(14.4, 68.8)
      ..cubicTo(14.4, 73.4678, 16.2543, 77.9444, 19.5549, 81.2451)
      ..cubicTo(22.8556, 84.5457, 27.3322, 86.4, 32, 86.4)
      ..lineTo(64, 86.4)
      ..cubicTo(68.6678, 86.4, 73.1444, 84.5457, 76.4451, 81.2451)
      ..cubicTo(79.7457, 77.9444, 81.6, 73.4678, 81.6, 68.8)
      ..lineTo(81.6, 43.2)
      ..cubicTo(81.6, 41.0783, 80.7572, 39.0434, 79.2569, 37.5431)
      ..cubicTo(77.7566, 36.0429, 75.7217, 35.2, 73.6, 35.2)
      ..lineTo(70.4, 35.2)
      ..cubicTo(70.4, 41.1409, 68.04, 46.8384, 63.8392, 51.0392)
      ..cubicTo(59.6384, 55.24, 53.9409, 57.6, 48, 57.6)
      ..cubicTo(42.0592, 57.6, 36.3616, 55.24, 32.1608, 51.0392)
      ..cubicTo(27.96, 46.8384, 25.6, 41.1409, 25.6, 35.2)
      ..close()
      ..moveTo(32, 35.2)
      ..lineTo(64, 35.2)
      ..cubicTo(64, 39.4435, 62.3143, 43.5131, 59.3137, 46.5137)
      ..cubicTo(56.3131, 49.5143, 52.2435, 51.2, 48, 51.2)
      ..cubicTo(43.7565, 51.2, 39.6869, 49.5143, 36.6863, 46.5137)
      ..cubicTo(33.6857, 43.5131, 32, 39.4435, 32, 35.2)
      ..close();
  }

  @override
  bool shouldRepaint(covariant _ZeinaLogoPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
