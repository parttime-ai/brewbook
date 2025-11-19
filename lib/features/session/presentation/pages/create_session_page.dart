/// Create Session Page
/// 
/// Reference: concept/create_session.html
/// 
/// Navigation:
/// - Solo → session_settings.html
/// - Group → group_session_settings.html
/// - Back → home_page.html

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

enum SessionMode { solo, group }

class CreateSessionPage extends StatefulWidget {
  const CreateSessionPage({super.key});

  @override
  State<CreateSessionPage> createState() => _CreateSessionPageState();
}

class _CreateSessionPageState extends State<CreateSessionPage> {
  SessionMode _currentMode = SessionMode.solo;
  final List<CoffeeCardData> _coffeeCards = [CoffeeCardData()];
  bool _isFormValid = false;

  void _switchMode(SessionMode mode) {
    setState(() {
      _currentMode = mode;
    });
    _validateForm();
  }

  void _validateForm() {
    // Check that all coffee cards have all required fields filled
    final isValid = _coffeeCards.isNotEmpty &&
        _coffeeCards.every((card) =>
            card.coffeeName.trim().isNotEmpty &&
            card.variety.trim().isNotEmpty &&
            card.origin.trim().isNotEmpty &&
            card.roastLevel.isNotEmpty);
    
    setState(() {
      _isFormValid = isValid;
    });
  }

  void _addCoffeeCard() {
    setState(() {
      _coffeeCards.add(CoffeeCardData());
    });
  }

  void _removeCoffeeCard(int index) {
    if (_coffeeCards.length > 1) {
      setState(() {
        _coffeeCards.removeAt(index);
      });
      _validateForm();
    }
  }

  void _updateCoffeeCard(int index, CoffeeCardData data) {
    setState(() {
      _coffeeCards[index] = data;
    });
    _validateForm();
  }

  void _handleContinue() {
    if (_isFormValid) {
      if (_currentMode == SessionMode.solo) {
        context.push('/session-settings');
      } else {
        context.push('/group-session-settings');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cleanBeige,
      appBar: AppBar(
        backgroundColor: AppTheme.cleanBeige,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.primary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          _currentMode == SessionMode.solo
              ? 'Create Solo Session'
              : 'Create Group Session',
          style: AppTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: AppTheme.primary),
            onPressed: () {
              // TODO: Show help modal
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Mode toggle
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppTheme.radius * 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _ModeToggleButton(
                            label: 'Solo',
                            icon: Icons.person,
                            isSelected: _currentMode == SessionMode.solo,
                            onTap: () => _switchMode(SessionMode.solo),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: _ModeToggleButton(
                            label: 'Group',
                            icon: Icons.people,
                            isSelected: _currentMode == SessionMode.group,
                            onTap: () => _switchMode(SessionMode.group),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Coffee cards
                  ...List.generate(_coffeeCards.length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _coffeeCards.length - 1 ? 16 : 0,
                      ),
                      child: CoffeeCard(
                        data: _coffeeCards[index],
                        index: index,
                        canRemove: _coffeeCards.length > 1,
                        onChanged: (data) => _updateCoffeeCard(index, data),
                        onRemove: () => _removeCoffeeCard(index),
                      ),
                    );
                  }),

                  const SizedBox(height: 16),

                  // Add coffee button
                  OutlinedButton.icon(
                    onPressed: _addCoffeeCard,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Another Coffee'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.accent,
                      side: const BorderSide(color: AppTheme.accent, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                      ),
                    ),
                  ),

                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),

          // Bottom CTA
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cleanBeige,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: PrimaryButton(
              text: 'Continue to Settings',
              onPressed: _isFormValid ? _handleContinue : null,
              icon: Icons.settings,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeToggleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeToggleButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radius),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected
                  ? AppTheme.accentForeground
                  : AppTheme.primary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? AppTheme.accentForeground
                    : AppTheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CoffeeCardData {
  String coffeeName = '';
  String roaster = '';
  String variety = '';
  String origin = '';
  String price = '';
  String roastLevel = '';
  String? photoPath;
  List<String> flavors = [];

  bool get isValid =>
      coffeeName.trim().isNotEmpty &&
      variety.trim().isNotEmpty &&
      origin.trim().isNotEmpty &&
      roastLevel.isNotEmpty;
}

class CoffeeCard extends StatefulWidget {
  final CoffeeCardData data;
  final int index;
  final bool canRemove;
  final void Function(CoffeeCardData) onChanged;
  final VoidCallback onRemove;

  const CoffeeCard({
    super.key,
    required this.data,
    required this.index,
    required this.canRemove,
    required this.onChanged,
    required this.onRemove,
  });

  @override
  State<CoffeeCard> createState() => _CoffeeCardState();
}

class _CoffeeCardState extends State<CoffeeCard> {
  late CoffeeCardData _data;
  late TextEditingController _nameController;
  late TextEditingController _roasterController;
  late TextEditingController _varietyController;
  late TextEditingController _originController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _data = CoffeeCardData()
      ..coffeeName = widget.data.coffeeName
      ..roaster = widget.data.roaster
      ..variety = widget.data.variety
      ..origin = widget.data.origin
      ..price = widget.data.price
      ..roastLevel = widget.data.roastLevel
      ..photoPath = widget.data.photoPath
      ..flavors = List.from(widget.data.flavors);
    
    _nameController = TextEditingController(text: _data.coffeeName);
    _roasterController = TextEditingController(text: _data.roaster);
    _varietyController = TextEditingController(text: _data.variety);
    _originController = TextEditingController(text: _data.origin);
    _priceController = TextEditingController(text: _data.price);
    
    _nameController.addListener(() {
      setState(() {
        _data.coffeeName = _nameController.text;
        _updateData();
      });
    });
    _roasterController.addListener(() {
      setState(() {
        _data.roaster = _roasterController.text;
        _updateData();
      });
    });
    _varietyController.addListener(() {
      setState(() {
        _data.variety = _varietyController.text;
        _updateData();
      });
    });
    _originController.addListener(() {
      setState(() {
        _data.origin = _originController.text;
        _updateData();
      });
    });
    _priceController.addListener(() {
      setState(() {
        _data.price = _priceController.text;
        _updateData();
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roasterController.dispose();
    _varietyController.dispose();
    _originController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _updateData() {
    widget.onChanged(_data);
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Coffee Details',
                style: AppTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
              if (widget.canRemove)
                TextButton.icon(
                  onPressed: widget.onRemove,
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Remove'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.destructive,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 20),

          // Coffee Name
          AppTextField(
            label: 'Coffee Name',
            hintText: 'Enter coffee name',
            controller: _nameController,
            required: true,
          ),

          const SizedBox(height: 16),

          // Roaster
          AppTextField(
            label: 'Roaster',
            hintText: 'Enter roaster name (Optional)',
            controller: _roasterController,
          ),

          const SizedBox(height: 16),

          // Variety
          AppTextField(
            label: 'Variety',
            hintText: 'e.g., Bourbon, Geisha, Typica',
            controller: _varietyController,
            required: true,
          ),

          const SizedBox(height: 16),

          // Origin
          AppTextField(
            label: 'Origin',
            hintText: 'e.g., Ethiopia, Colombia',
            controller: _originController,
            required: true,
          ),

          const SizedBox(height: 16),

          // Price
          AppTextField(
            label: 'Price per kg',
            hintText: '0.00',
            controller: _priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 16, right: 8),
              child: Text('\$', style: TextStyle(color: AppTheme.mutedForeground)),
            ),
          ),

          const SizedBox(height: 16),

          // Roast Level
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  text: 'Roast Level',
                  style: AppTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.foreground,
                  ),
                  children: [
                    TextSpan(
                      text: ' *',
                      style: AppTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.accent,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Light', 'Medium', 'Dark', 'Unknown'].map((level) {
                  final isSelected = _data.roastLevel == level;
                  return ChoiceChip(
                    label: Text(level),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _data.roastLevel = selected ? level : 'Unknown';
                        _updateData();
                      });
                    },
                    selectedColor: AppTheme.accent,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppTheme.accentForeground
                          : AppTheme.foreground,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Photo upload placeholder
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add Photo (Optional)',
                style: AppTheme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.foreground,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () {
                  // TODO: Implement image picker
                },
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppTheme.muted,
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                    border: Border.all(
                      color: AppTheme.border,
                      style: BorderStyle.solid,
                      width: 2,
                    ),
                  ),
                  child: _data.photoPath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(AppTheme.radius),
                          child: Image.asset(
                            _data.photoPath!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.camera_alt,
                              size: 48,
                              color: AppTheme.secondary,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap to add photo',
                              style: AppTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

