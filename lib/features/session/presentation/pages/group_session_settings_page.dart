/// Group Session Settings Page
/// 
/// Reference: concept/group_session_settings.html
/// 
/// Navigation:
/// - Start Session (host) → coffee_tasting.html
/// - Back → create_session.html

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

enum FlightMode { lockOrder, freeExploration, randomize }

class GroupSessionSettingsPage extends StatefulWidget {
  const GroupSessionSettingsPage({super.key});

  @override
  State<GroupSessionSettingsPage> createState() => _GroupSessionSettingsPageState();
}

class _GroupSessionSettingsPageState extends State<GroupSessionSettingsPage> {
  bool _allowLateJoin = true;
  FlightMode _flightMode = FlightMode.lockOrder;
  bool _showQRCode = false;
  String _sessionCode = 'ETH-2024'; // TODO: Generate actual session code

  void _handleStartSession() {
    // TODO: Start session and navigate to tasting
    context.push('/tasting');
  }

  void _toggleQRCode() {
    setState(() {
      _showQRCode = !_showQRCode;
    });
  }

  void _copySessionCode() {
    // TODO: Copy to clipboard
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Session code copied to clipboard'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.card,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.foreground),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Group Session Settings',
              style: AppTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.foreground,
              ),
            ),
            Text(
              'Host & manage collaborative tastings',
              style: AppTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.mutedForeground,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.accent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.people,
              color: AppTheme.accentForeground,
              size: 20,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Group Management Section
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppTheme.accent,
                                borderRadius: BorderRadius.circular(AppTheme.radius),
                              ),
                              child: const Icon(
                                Icons.people,
                                color: AppTheme.accentForeground,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Group Management',
                              style: AppTheme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.foreground,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Allow Late Join Toggle
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.muted,
                            borderRadius: BorderRadius.circular(AppTheme.radius),
                            border: Border.all(color: AppTheme.border),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Allow Late Join',
                                      style: AppTheme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppTheme.foreground,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Participants can join after the session starts',
                                      style: AppTheme.textTheme.bodySmall?.copyWith(
                                        color: AppTheme.mutedForeground,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: _allowLateJoin,
                                onChanged: (value) {
                                  setState(() {
                                    _allowLateJoin = value;
                                  });
                                },
                                activeColor: AppTheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Session Flow Section
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppTheme.accent,
                                borderRadius: BorderRadius.circular(AppTheme.radius),
                              ),
                              child: const Icon(
                                Icons.layers,
                                color: AppTheme.accentForeground,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Session Flow & Tools',
                              style: AppTheme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.foreground,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Configure how participants experience multiple coffees',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Flight Mode Options
                        _FlightModeOption(
                          label: 'Lock Order',
                          description: 'Everyone tastes in the same sequence',
                          icon: Icons.lock,
                          isSelected: _flightMode == FlightMode.lockOrder,
                          onTap: () {
                            setState(() {
                              _flightMode = FlightMode.lockOrder;
                            });
                          },
                        ),
                        const SizedBox(height: 12),
                        _FlightModeOption(
                          label: 'Free Exploration',
                          description: 'Participants can taste in any order',
                          icon: Icons.explore,
                          isSelected: _flightMode == FlightMode.freeExploration,
                          onTap: () {
                            setState(() {
                              _flightMode = FlightMode.freeExploration;
                            });
                          },
                        ),
                        const SizedBox(height: 12),
                        _FlightModeOption(
                          label: 'Randomize (Blind)',
                          description: 'Random order for unbiased tasting',
                          icon: Icons.shuffle,
                          isSelected: _flightMode == FlightMode.randomize,
                          onTap: () {
                            setState(() {
                              _flightMode = FlightMode.randomize;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // QR Code & Session Code Section
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Share Session',
                              style: AppTheme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.foreground,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                _showQRCode ? Icons.visibility_off : Icons.qr_code,
                                color: AppTheme.accent,
                              ),
                              onPressed: _toggleQRCode,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (_showQRCode) ...[
                          // QR Code Display
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(AppTheme.radius),
                              border: Border.all(color: AppTheme.border),
                            ),
                            child: Center(
                              child: QrImageView(
                                data: _sessionCode,
                                version: QrVersions.auto,
                                size: 200,
                                backgroundColor: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        // Session Code
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.muted,
                            borderRadius: BorderRadius.circular(AppTheme.radius),
                            border: Border.all(color: AppTheme.border),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Session Code',
                                style: AppTheme.textTheme.bodySmall?.copyWith(
                                  color: AppTheme.mutedForeground,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _sessionCode,
                                style: AppTheme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontFamily: AppTheme.fontMono,
                                  color: AppTheme.primary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                onPressed: _copySessionCode,
                                icon: const Icon(Icons.copy, size: 18),
                                label: const Text('Copy Code'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.primary,
                                  side: const BorderSide(color: AppTheme.primary),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(AppTheme.radius),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),

          // Bottom Action Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.card,
              border: Border(
                top: BorderSide(color: AppTheme.border),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: PrimaryButton(
              text: 'Start Session',
              onPressed: _handleStartSession,
              icon: Icons.play_arrow,
            ),
          ),
        ],
      ),
    );
  }
}

class _FlightModeOption extends StatelessWidget {
  final String label;
  final String description;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _FlightModeOption({
    required this.label,
    required this.description,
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.muted,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(
            color: isSelected ? AppTheme.accent : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Radio<FlightMode>(
              value: isSelected ? FlightMode.lockOrder : (label == 'Free Exploration' ? FlightMode.freeExploration : FlightMode.randomize),
              groupValue: isSelected ? FlightMode.lockOrder : (label == 'Free Exploration' ? FlightMode.freeExploration : FlightMode.randomize),
              onChanged: (_) => onTap(),
              activeColor: AppTheme.accent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppTheme.foreground,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              icon,
              color: AppTheme.primary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

