/// Coffee Tasting Page
/// 
/// Reference: concept/coffee_tasting.html
/// 
/// Navigation:
/// - Finish Session → tasting_completed.html
/// - Abandon → home_page.html (with confirmation)
/// - Multi-coffee navigation (internal)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

class CoffeeTastingPage extends StatefulWidget {
  const CoffeeTastingPage({super.key});

  @override
  State<CoffeeTastingPage> createState() => _CoffeeTastingPageState();
}

class _CoffeeTastingPageState extends State<CoffeeTastingPage> {
  int _currentCoffeeIndex = 0;
  final int _totalCoffees = 5;
  
  final Map<String, int?> _ratings = {
    'fragrance': null,
    'aroma': null,
    'flavor': null,
    'aftertaste': null,
    'mouthfeel': null,
    'acidity': null,
    'sweetness': null,
    'impression': null,
  };
  
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _setRating(String attribute, int value) {
    setState(() {
      _ratings[attribute] = value;
    });
  }

  bool _areAllAttributesRated() {
    return _ratings.values.every((rating) => rating != null);
  }

  void _handlePrevious() {
    if (_currentCoffeeIndex > 0) {
      setState(() {
        _currentCoffeeIndex--;
        // TODO: Load ratings for previous coffee
        _ratings.updateAll((key, value) => null);
      });
    }
  }

  void _handleNext() {
    if (!_areAllAttributesRated()) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please rate all attributes before continuing'),
          backgroundColor: AppTheme.destructive,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radius),
          ),
        ),
      );
      return;
    }

    if (_currentCoffeeIndex < _totalCoffees - 1) {
      setState(() {
        _currentCoffeeIndex++;
        // TODO: Save current ratings and load next coffee's ratings
        _ratings.updateAll((key, value) => null);
        _notesController.clear();
      });
    } else {
      _handleFinish();
    }
  }

  void _handleFinish() {
    // TODO: Save tasting notes and navigate to completed page
    context.push('/tasting-completed');
  }

  String _getRatingLabel(int value) {
    if (value <= 3) return 'Low';
    if (value <= 6) return 'Medium';
    return 'High';
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_currentCoffeeIndex + 1) / _totalCoffees;

    return Scaffold(
      backgroundColor: AppTheme.muted,
      appBar: AppBar(
        backgroundColor: AppTheme.card,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.foreground),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Ethiopian Specialty Flight',
          style: AppTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.foreground,
          ),
        ),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: AppTheme.foreground),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    Icon(Icons.share, size: 20),
                    SizedBox(width: 12),
                    Text('Share Session'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.download, size: 20),
                    SizedBox(width: 12),
                    Text('Export Results'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'end',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 20, color: AppTheme.destructive),
                    SizedBox(width: 12),
                    Text('End Session', style: TextStyle(color: AppTheme.destructive)),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coffee ${_currentCoffeeIndex + 1} of $_totalCoffees',
                  style: AppTheme.textTheme.titleSmall?.copyWith(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: AppTheme.muted,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Coffee Info Card
            AppCard(
              child: Column(
                children: [
                  // Coffee Image
                  Container(
                    width: double.infinity,
                    height: 192,
                    decoration: BoxDecoration(
                      color: AppTheme.muted,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                      child: Image.network(
                        'https://storage.googleapis.com/uxpilot-auth.appspot.com/4b2b8cbec9-0bf2d55540d9a26eef16.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.coffee, size: 64, color: AppTheme.secondary),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Coffee Name
                  Text(
                    'Yirgacheffe Natural',
                    style: AppTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kochere Coffee',
                    style: AppTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Coffee Details Grid
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Origin',
                              style: AppTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.mutedForeground,
                              ),
                            ),
                            Text(
                              'Ethiopia, Yirgacheffe',
                              style: AppTheme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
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
                              'Variety',
                              style: AppTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.mutedForeground,
                              ),
                            ),
                            Text(
                              'Heirloom',
                              style: AppTheme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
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
                              'Light',
                              style: AppTheme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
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
                              'Price/kg',
                              style: AppTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.mutedForeground,
                              ),
                            ),
                            Text(
                              '\$42.50',
                              style: AppTheme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Flavor Profile
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flavor Profile',
                        style: AppTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.mutedForeground,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['Fruity', 'Floral', 'Bright', 'Citrusy'].map((flavor) {
                          return Chip(
                            label: Text(flavor),
                            backgroundColor: AppTheme.accent.withOpacity(0.2),
                            labelStyle: TextStyle(
                              color: AppTheme.accent,
                              fontSize: 12,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Rating Section
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rate This Coffee',
                    style: AppTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Impression of quality',
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Rating Scale Guide
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.muted,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '1-3: Low',
                            style: AppTheme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '4-6: Medium',
                            style: AppTheme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '7-9: High',
                            style: AppTheme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Rating Attributes
                  ..._ratings.keys.map((attribute) {
                    return _RatingAttribute(
                      label: attribute.substring(0, 1).toUpperCase() + attribute.substring(1),
                      value: _ratings[attribute],
                      onRatingSelected: (value) => _setRating(attribute, value),
                    );
                  }).toList(),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Notes Section
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tasting Notes',
                    style: AppTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notesController,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: 'Add your tasting notes...',
                      hintStyle: AppTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.mutedForeground.withOpacity(0.6),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                        borderSide: const BorderSide(
                          color: AppTheme.accent,
                          width: 2,
                        ),
                      ),
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Navigation Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _currentCoffeeIndex > 0 ? _handlePrevious : null,
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('Previous'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.foreground,
                      side: const BorderSide(color: AppTheme.border),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: PrimaryButton(
                    text: _currentCoffeeIndex < _totalCoffees - 1 ? 'Next' : 'Finish',
                    onPressed: _areAllAttributesRated() ? _handleNext : null,
                    icon: _currentCoffeeIndex < _totalCoffees - 1
                        ? Icons.arrow_forward
                        : Icons.check,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Coffee Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_totalCoffees, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index == _currentCoffeeIndex
                        ? AppTheme.primary
                        : AppTheme.muted,
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),

            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }
}

class _RatingAttribute extends StatelessWidget {
  final String label;
  final int? value;
  final void Function(int) onRatingSelected;

  const _RatingAttribute({
    required this.label,
    required this.value,
    required this.onRatingSelected,
  });

  String _getRatingLabel(int value) {
    if (value <= 3) return 'Low';
    if (value <= 6) return 'Medium';
    return 'High';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value != null
                    ? '$value - ${_getRatingLabel(value!)}'
                    : 'Not rated',
                style: AppTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.mutedForeground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(9, (index) {
              final rating = index + 1;
              final isSelected = value == rating;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: InkWell(
                    onTap: () => onRatingSelected(rating),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 32,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.primary
                            : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primary
                              : AppTheme.border,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          '$rating',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? AppTheme.primaryForeground
                                : AppTheme.foreground,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

