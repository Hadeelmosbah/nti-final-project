import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_color.dart';
import '../../../onboarding/presentation/screens/onboarding_screen.dart';
import '../widgets/splash_background.dart';
import '../widgets/splash_branding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _brandingFade;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );
    _brandingFade =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween<double>(begin: 0, end: 1), weight: 28),
          TweenSequenceItem(tween: ConstantTween<double>(1), weight: 40),
          TweenSequenceItem(tween: Tween<double>(begin: 1, end: 0), weight: 28),
        ]).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
    _animationController.addStatusListener(_handleAnimationStatus);
    _animationController.forward();
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _navigateToOnboarding();
    }
  }

  void _navigateToOnboarding() {
    if (!mounted || _hasNavigated) {
      return;
    }
    _hasNavigated = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const OnboardingScreen(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.removeStatusListener(_handleAnimationStatus);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.espresso,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final scale = math
              .min(constraints.maxWidth / 390, constraints.maxHeight / 844)
              .clamp(0.65, 1.2)
              .toDouble();

          return Stack(
            fit: StackFit.expand,
            children: [
              SplashBackground(scale: scale),
              SplashBranding(scale: scale, fadeAnimation: _brandingFade),
            ],
          );
        },
      ),
    );
  }
}
