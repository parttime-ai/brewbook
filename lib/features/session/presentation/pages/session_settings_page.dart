/// Session Settings Page - Solo Session
/// 
/// Reference: concept/session_settings.html
/// 
/// Navigation:
/// - Start Tasting → coffee_tasting.html
/// - Back → create_session.html

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';

class SessionSettingsPage extends StatefulWidget {
  const SessionSettingsPage({super.key});

  @override
  State<SessionSettingsPage> createState() => _SessionSettingsPageState();
}

class _SessionSettingsPageState extends State<SessionSettingsPage> {
  bool _blindTastingMode = false;

  void _handleStartTasting() {
    // TODO: Navigate to tasting page with settings
    context.push('/tasting');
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
        title: Text(
          'Solo Session Settings',
          style: AppTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.foreground,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // Sensory Calibration Tools Section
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
                                Icons.visibility_off,
                                color: AppTheme.accentForeground,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Sensory Calibration Tools',
                                style: AppTheme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'For advanced tasters who want structured evaluation',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Blind Tasting Mode Toggle
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.muted,
                            borderRadius: BorderRadius.circular(AppTheme.radius),
                            border: Border.all(color: AppTheme.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Blind Tasting Mode',
                                    style: AppTheme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.foreground,
                                    ),
                                  ),
                                  Switch(
                                    value: _blindTastingMode,
                                    onChanged: (value) {
                                      setState(() {
                                        _blindTastingMode = value;
                                      });
                                    },
                                    activeColor: AppTheme.primary,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Temporarily hides coffee details until notes are completed',
                                style: AppTheme.textTheme.bodySmall?.copyWith(
                                  color: AppTheme.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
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
              text: 'Start Tasting',
              onPressed: _handleStartTasting,
              icon: Icons.play_arrow,
            ),
          ),
        ],
      ),
    );
  }
}

