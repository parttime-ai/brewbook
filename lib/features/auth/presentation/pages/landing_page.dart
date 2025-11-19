/// Landing Page - Splash Screen
/// 
/// Reference: concept/landing_page.html
/// 
/// Animated splash screen with coffee icon, pulse rings, and steam effects.
/// Auto-navigates to start page after 3 seconds.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../theme/app_theme.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _spinController;
  late AnimationController _steamController;
  late AnimationController _fadeController;

  late Animation<double> _pulseAnimation1;
  late Animation<double> _pulseAnimation2;
  late Animation<double> _fadeAnimation;
  late Animation<double> _fadeAnimation2;
  late Animation<double> _fadeAnimation3;

  @override
  void initState() {
    super.initState();

    // Pulse ring animations
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _pulseAnimation1 = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeOut,
      ),
    );

    _pulseAnimation2 = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeOut),
      ),
    );

    // Spin animation for loading indicator
    _spinController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // Steam animation
    _steamController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // Fade in animations
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _fadeAnimation2 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
      ),
    );

    _fadeAnimation3 = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    _fadeController.forward();

    // Navigate to start page after 3 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        context.go('/start');
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _spinController.dispose();
    _steamController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primary,
              AppTheme.primary,
              const Color(0xFF5A3E2B),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Decorative blur circles
            Positioned(
              top: 32,
              left: 32,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppTheme.secondary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: 128,
              right: 48,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 128,
              left: 64,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.secondary.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 64,
              right: 32,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Coffee icon with pulse rings
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 32),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Outer pulse ring 1
                          AnimatedBuilder(
                            animation: _pulseAnimation1,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _pulseAnimation1.value,
                                child: Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppTheme.secondary.withOpacity(0.3),
                                      width: 2,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          // Outer pulse ring 2 (delayed)
                          AnimatedBuilder(
                            animation: _pulseAnimation2,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _pulseAnimation2.value * 0.8,
                                child: Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppTheme.secondary.withOpacity(0.2),
                                      width: 2,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          // Icon container
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: AppTheme.secondary.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: AppTheme.secondary,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.secondary.withOpacity(0.3),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.coffee,
                                  color: AppTheme.primary,
                                  size: 32,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Title and tagline
                  FadeTransition(
                    opacity: _fadeAnimation2,
                    child: Column(
                      children: [
                        Text(
                          'BrewBook',
                          style: AppTheme.textTheme.displayLarge?.copyWith(
                            color: AppTheme.primaryForeground,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Taste Better. Together.',
                          style: AppTheme.textTheme.titleLarge?.copyWith(
                            color: AppTheme.primaryForeground.withOpacity(0.7),
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 64),

                  // Loading indicator
                  FadeTransition(
                    opacity: _fadeAnimation3,
                    child: Column(
                      children: [
                        SizedBox(
                          width: 32,
                          height: 32,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppTheme.secondary.withOpacity(0.3),
                                    width: 2,
                                  ),
                                ),
                              ),
                              AnimatedBuilder(
                                animation: _spinController,
                                builder: (context, child) {
                                  return Transform.rotate(
                                    angle: _spinController.value * 2 * 3.14159,
                                    child: Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border(
                                          top: BorderSide(
                                            color: AppTheme.secondary,
                                            width: 2,
                                          ),
                                          right: BorderSide(
                                            color: Colors.transparent,
                                            width: 2,
                                          ),
                                          bottom: BorderSide(
                                            color: Colors.transparent,
                                            width: 2,
                                          ),
                                          left: BorderSide(
                                            color: Colors.transparent,
                                            width: 2,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Brewing your experience...',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.primaryForeground.withOpacity(0.6),
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Steam puffs at bottom
            Positioned(
              bottom: 64,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return AnimatedBuilder(
                    animation: _steamController,
                    builder: (context, child) {
                      final delay = index * 0.5;
                      final progress = (_steamController.value + delay) % 1.0;
                      final opacity = (1.0 - progress) * 0.6;
                      final translateY = progress * -30.0;

                      return Transform.translate(
                        offset: Offset(0, translateY),
                        child: Opacity(
                          opacity: opacity,
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppTheme.secondary.withOpacity(0.4),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

