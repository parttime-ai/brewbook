/// Tasting Results Page
/// 
/// Reference: concept/tasting_result.html
/// 
/// Navigation:
/// - Back → home_page.html

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

class TastingResultsPage extends StatelessWidget {
  const TastingResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.card,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back,
              color: AppTheme.foreground,
              size: 20,
            ),
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Session Results',
          style: AppTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.foreground,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Winner Coffee Card
            _WinnerCoffeeCard(
              name: 'Ethiopian Yirgacheffe',
              roaster: 'Blue Bottle Coffee',
              origin: 'Gedeb, Ethiopia',
              variety: 'Heirloom',
              tags: ['Floral', 'Citrus', 'Tea-like'],
              price: '\$24.50/kg',
              roastLevel: 'Light',
              averageScore: 8.6,
              ratings: [8.9, 8.7, 8.8, 8.5, 8.2, 8.9, 9.0, 8.5],
            ),
            const SizedBox(height: 16),
            // Other Coffee Cards
            _CoffeeResultCard(
              name: 'Colombian Huila',
              roaster: 'Counter Culture Coffee',
              origin: 'Huila, Colombia',
              variety: 'Caturra',
              tags: ['Chocolate', 'Caramel', 'Nutty'],
              price: '\$18.75/kg',
              roastLevel: 'Medium',
              averageScore: 7.8,
              ratings: [7.8, 8.0, 7.9, 7.6, 8.1, 7.7, 7.5, 8.2],
              color: AppTheme.secondary,
            ),
            const SizedBox(height: 16),
            _CoffeeResultCard(
              name: 'Guatemalan Antigua',
              roaster: 'Intelligentsia Coffee',
              origin: 'Antigua, Guatemala',
              variety: 'Bourbon',
              tags: ['Spicy', 'Smoky', 'Full Body'],
              price: '\$22.00/kg',
              roastLevel: 'Medium-Dark',
              averageScore: 7.4,
              ratings: [7.2, 7.5, 7.6, 7.8, 7.9, 7.1, 6.9, 7.3],
              color: AppTheme.primary,
            ),
            const SizedBox(height: 16),
            _CoffeeResultCard(
              name: 'Brazilian Cerrado',
              roaster: 'Stumptown Coffee',
              origin: 'Cerrado, Brazil',
              variety: 'Mundo Novo',
              tags: ['Nutty', 'Cocoa', 'Balanced'],
              price: '\$16.25/kg',
              roastLevel: 'Medium',
              averageScore: 7.1,
              ratings: [7.0, 7.2, 7.1, 6.9, 7.3, 7.2, 7.0, 7.1],
              color: AppTheme.accent,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _WinnerCoffeeCard extends StatelessWidget {
  final String name;
  final String roaster;
  final String origin;
  final String variety;
  final List<String> tags;
  final String price;
  final String roastLevel;
  final double averageScore;
  final List<double> ratings;

  const _WinnerCoffeeCard({
    required this.name,
    required this.roaster,
    required this.origin,
    required this.variety,
    required this.tags,
    required this.price,
    required this.roastLevel,
    required this.averageScore,
    required this.ratings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radius * 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events,
                color: Color(0xFF6B4F3A),
                size: 24,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF5A3E2B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  roaster,
                  style: AppTheme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF5A3E2B),
                  ),
                ),
                Text(
                  '$origin • $variety',
                  style: AppTheme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF5A3E2B),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: tags.map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tag,
                        style: AppTheme.textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF5A3E2B),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price',
                            style: AppTheme.textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF5A3E2B),
                            ),
                          ),
                          Text(
                            price,
                            style: AppTheme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontFamily: AppTheme.fontMono,
                              color: const Color(0xFF5A3E2B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Roast Level',
                            style: AppTheme.textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF5A3E2B),
                            ),
                          ),
                          Text(
                            roastLevel,
                            style: AppTheme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF5A3E2B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: RadarChart(
                    ratings: ratings,
                    color: const Color(0xFFFFD700),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6B4F3A),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          averageScore.toStringAsFixed(1),
                          style: AppTheme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontFamily: AppTheme.fontMono,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Average Score',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: Colors.white,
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

class _CoffeeResultCard extends StatelessWidget {
  final String name;
  final String roaster;
  final String origin;
  final String variety;
  final List<String> tags;
  final String price;
  final String roastLevel;
  final double averageScore;
  final List<double> ratings;
  final Color color;

  const _CoffeeResultCard({
    required this.name,
    required this.roaster,
    required this.origin,
    required this.variety,
    required this.tags,
    required this.price,
    required this.roastLevel,
    required this.averageScore,
    required this.ratings,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: AppTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.foreground,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            roaster,
            style: AppTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.mutedForeground,
            ),
          ),
          Text(
            '$origin • $variety',
            style: AppTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tag,
                  style: AppTheme.textTheme.bodySmall?.copyWith(
                    color: color,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Price',
                      style: AppTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.mutedForeground,
                      ),
                    ),
                    Text(
                      price,
                      style: AppTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontFamily: AppTheme.fontMono,
                        color: AppTheme.foreground,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Roast Level',
                      style: AppTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.mutedForeground,
                      ),
                    ),
                    Text(
                      roastLevel,
                      style: AppTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: RadarChart(
              ratings: ratings,
              color: color,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    averageScore.toStringAsFixed(1),
                    style: AppTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: AppTheme.fontMono,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Average Score',
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RadarChart extends StatelessWidget {
  final List<double> ratings;
  final Color color;

  const RadarChart({
    super.key,
    required this.ratings,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RadarChartPainter(
        ratings: ratings,
        color: color,
      ),
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final List<double> ratings;
  final Color color;
  static const List<String> attributes = [
    'Fragrance',
    'Aroma',
    'Flavor',
    'Aftertaste',
    'Mouthfeel',
    'Impression',
    'Acidity',
    'Sweetness',
  ];

  _RadarChartPainter({
    required this.ratings,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width < size.height ? size.width : size.height) / 2 - 20;
    final maxValue = 10.0;

    // Draw grid circles
    final gridPaint = Paint()
      ..color = AppTheme.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 1; i <= 5; i++) {
      final gridRadius = radius * (i / 5);
      canvas.drawCircle(center, gridRadius, gridPaint);
    }

    // Draw axis lines
    final axisPaint = Paint()
      ..color = AppTheme.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < attributes.length; i++) {
      final angle = (i * 2 * 3.14159) / attributes.length - 3.14159 / 2;
      final endX = center.dx + radius * 1.1 * math.cos(angle);
      final endY = center.dy + radius * 1.1 * math.sin(angle);
      canvas.drawLine(center, Offset(endX, endY), axisPaint);

      // Draw attribute labels
      final labelX = center.dx + radius * 1.2 * math.cos(angle);
      final labelY = center.dy + radius * 1.2 * math.sin(angle);
      final textPainter = TextPainter(
        text: TextSpan(
          text: attributes[i],
          style: TextStyle(
            fontSize: 10,
            color: AppTheme.foreground,
            fontWeight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          labelX - textPainter.width / 2,
          labelY - textPainter.height / 2,
        ),
      );
    }

    // Draw data polygon
    final path = Path();
    for (int i = 0; i < ratings.length; i++) {
      final angle = (i * 2 * 3.14159) / ratings.length - 3.14159 / 2;
      final value = ratings[i] / maxValue;
      final x = center.dx + radius * value * math.cos(angle);
      final y = center.dy + radius * value * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    // Fill polygon
    final fillPaint = Paint()
      ..color = color.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, fillPaint);

    // Draw polygon outline
    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawPath(path, linePaint);

    // Draw data points
    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    for (int i = 0; i < ratings.length; i++) {
      final angle = (i * 2 * 3.14159) / ratings.length - 3.14159 / 2;
      final value = ratings[i] / maxValue;
      final x = center.dx + radius * value * math.cos(angle);
      final y = center.dy + radius * value * math.sin(angle);
      canvas.drawCircle(Offset(x, y), 4, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

