/// Tasting Completed Page
/// 
/// Reference: concept/tasting_completed.html
/// 
/// Navigation:
/// - View Results → tasting_result.html
/// - Back to Home → home_page.html
/// - Start New Session → create_session.html

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

class TastingCompletedPage extends StatefulWidget {
  const TastingCompletedPage({super.key});

  @override
  State<TastingCompletedPage> createState() => _TastingCompletedPageState();
}

class _TastingCompletedPageState extends State<TastingCompletedPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _confettiController;
  final List<ConfettiParticle> _confetti = [];

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();
    _generateConfetti();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _generateConfetti() {
    final colors = [
      const Color(0xFFC28B62),
      const Color(0xFF5A3E2B),
      const Color(0xFF587D4B),
      const Color(0xFFF4EADA),
    ];
    for (int i = 0; i < 30; i++) {
      _confetti.add(ConfettiParticle(
        x: (i * 3.33) % 100,
        color: colors[i % colors.length],
        delay: i * 0.05,
      ));
    }
  }

  void _handleViewResults() {
    context.push('/results');
  }

  void _handleBackToHome() {
    context.go('/home');
  }

  void _handleNewSession() {
    context.push('/create-session');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F2),
      body: Stack(
        children: [
          // Confetti Animation
          AnimatedBuilder(
            animation: _confettiController,
            builder: (context, child) {
              return CustomPaint(
                painter: ConfettiPainter(
                  confetti: _confetti,
                  progress: _confettiController.value,
                ),
                size: Size.infinite,
              );
            },
          ),
          // Main Content
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        // Hero Section
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 600),
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.translate(
                                offset: Offset(0, 20 * (1 - value)),
                                child: child,
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 96,
                                    height: 96,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFC28B62),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFC28B62)
                                              .withOpacity(0.3),
                                          blurRadius: 24,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 1.0, end: 1.05),
                                      duration: const Duration(seconds: 2),
                                      curve: Curves.easeInOut,
                                      builder: (context, scale, child) {
                                        return Transform.scale(
                                          scale: scale,
                                          child: child,
                                        );
                                      },
                                      child: const Icon(
                                        Icons.local_cafe,
                                        color: Colors.white,
                                        size: 48,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: -8,
                                    right: -8,
                                    child: Container(
                                      width: 32,
                                      height: 32,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF587D4B),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Thank You for\nCompleting Your\nTasting Session!',
                                textAlign: TextAlign.center,
                                style: AppTheme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF5A3E2B),
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Your coffee journey has been saved',
                                style: AppTheme.textTheme.bodyLarge?.copyWith(
                                  color: const Color(0xFF5A3E2B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 48),
                        // Session Summary
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOut,
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.translate(
                                offset: Offset(0, 20 * (1 - value)),
                                child: child,
                              ),
                            );
                          },
                          child: AppCard(
                            backgroundColor: const Color(0xFFF4EADA),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFC28B62)
                                                .withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(
                                              AppTheme.radius,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.coffee,
                                            color: Color(0xFFC28B62),
                                            size: 24,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'COFFEES TASTED',
                                              style: AppTheme.textTheme
                                                  .bodySmall?.copyWith(
                                                color: const Color(0xFF5A3E2B),
                                                letterSpacing: 1.2,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              '5',
                                              style: AppTheme.textTheme
                                                  .headlineMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: const Color(0xFF5A3E2B),
                                                fontFamily: AppTheme.fontMono,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'AVG RATING',
                                          style: AppTheme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: const Color(0xFF5A3E2B),
                                            letterSpacing: 1.2,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Color(0xFFC28B62),
                                              size: 20,
                                            ),
                                            Text(
                                              '4.2',
                                              style: AppTheme.textTheme
                                                  .headlineMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: const Color(0xFF5A3E2B),
                                                fontFamily: AppTheme.fontMono,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Divider(
                                  color: Color(0xFFE5DDD4),
                                  height: 32,
                                ),
                                Text(
                                  'TOP RATED COFFEE',
                                  style: AppTheme.textTheme.bodySmall?.copyWith(
                                    color: const Color(0xFF5A3E2B),
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Ethiopian Yirgacheffe',
                                            style: AppTheme.textTheme
                                                .titleMedium?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF5A3E2B),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Floral, Citrus, Bright',
                                            style: AppTheme.textTheme.bodySmall
                                                ?.copyWith(
                                              color: const Color(0xFF5A3E2B),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFC28B62)
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radius,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Color(0xFFC28B62),
                                            size: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '4.8',
                                            style: AppTheme.textTheme.titleSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: const Color(0xFF5A3E2B),
                                              fontFamily: AppTheme.fontMono,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Action Buttons
                Container(
                  padding: const EdgeInsets.all(24),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        PrimaryButton(
                          text: 'View Results',
                          onPressed: _handleViewResults,
                          icon: Icons.arrow_forward,
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _handleBackToHome,
                          icon: const Icon(Icons.home, size: 18),
                          label: const Text('Back to Home'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF5A3E2B),
                            side: const BorderSide(
                              color: Color(0xFFE5DDD4),
                              width: 2,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppTheme.radius * 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _handleNewSession,
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Start New Session'),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF5A3E2B),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ConfettiParticle {
  final double x;
  final Color color;
  final double delay;

  ConfettiParticle({
    required this.x,
    required this.color,
    required this.delay,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> confetti;
  final double progress;

  ConfettiPainter({
    required this.confetti,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in confetti) {
      final adjustedProgress = ((progress - particle.delay).clamp(0.0, 1.0));
      if (adjustedProgress <= 0) continue;

      final y = size.height * adjustedProgress;
      final rotation = adjustedProgress * 720 * (3.14159 / 180);

      canvas.save();
      canvas.translate(
        size.width * (particle.x / 100),
        y,
      );
      canvas.rotate(rotation);
      canvas.drawCircle(
        Offset.zero,
        4,
        Paint()..color = particle.color.withOpacity(1 - adjustedProgress),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

