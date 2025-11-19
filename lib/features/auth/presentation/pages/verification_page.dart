/// Verification Page
/// 
/// Reference: concept/verification.html
/// 
/// Navigation:
/// - After verify → registered.html (login) or home_page.html
/// - Back → registration.html

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../theme/app_theme.dart';

class VerificationPage extends StatefulWidget {
  final String? email;

  const VerificationPage({
    super.key,
    this.email,
  });

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  bool _isResending = false;
  int _resendCountdown = 60;
  Timer? _countdownTimer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();

    // Bounce animation for icon
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.elasticOut,
      ),
    );

    // Pulse animation for checkmark
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    _bounceController.forward();
    _startCountdown();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _pulseController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_resendCountdown > 0) {
            _resendCountdown--;
            _canResend = false;
          } else {
            _canResend = true;
            timer.cancel();
          }
        });
      }
    });
  }

  Future<void> _handleResend() async {
    if (!_canResend || _isResending) return;

    setState(() {
      _isResending = true;
    });

    // TODO: Implement resend email logic
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isResending = false;
        _resendCountdown = 60;
        _canResend = false;
      });
      _startCountdown();
    }
  }

  void _handleOpenMailApp() {
    // TODO: Implement open mail app logic
    // For now, just show a message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening mail app...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleBack() {
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final email = widget.email ?? 'your email';

    return Scaffold(
      backgroundColor: AppTheme.cleanBeige,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.darkRoast),
          onPressed: _handleBack,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Verification icon with animations
              ScaleTransition(
                scale: _bounceAnimation,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: AppTheme.accentCopper,
                        borderRadius: BorderRadius.circular(AppTheme.radius * 2),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.accentCopper.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.mail_outline,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                    // Pulse checkmark
                    Positioned(
                      top: -8,
                      right: -8,
                      child: FadeTransition(
                        opacity: _pulseAnimation,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green,
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Header
              Text(
                'Verify Your Email',
                textAlign: TextAlign.center,
                style: AppTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkRoast,
                ),
              ),

              const SizedBox(height: 16),

              // Email instructions
              Column(
                children: [
                  Text(
                    'We sent a confirmation link to',
                    textAlign: TextAlign.center,
                    style: AppTheme.textTheme.bodyLarge?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    email,
                    textAlign: TextAlign.center,
                    style: AppTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.darkRoast,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please check your inbox and click the link to continue.',
                    textAlign: TextAlign.center,
                    style: AppTheme.textTheme.bodyLarge?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Open Mail App button
              PrimaryButton(
                text: 'Open Mail App',
                onPressed: _handleOpenMailApp,
                icon: Icons.open_in_new,
              ),

              const SizedBox(height: 24),

              // Resend email section
              Column(
                children: [
                  Text(
                    "Didn't receive the email?",
                    style: AppTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _canResend && !_isResending ? _handleResend : null,
                    child: _isResending
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            'Resend Email',
                            style: AppTheme.textTheme.titleMedium?.copyWith(
                              color: AppTheme.accentCopper,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                  if (!_canResend)
                    Text(
                      'You can resend in $_resendCountdown seconds',
                      style: AppTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.mutedForeground.withOpacity(0.6),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 48),

              // Help section
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radius * 1.5),
                  border: Border.all(color: AppTheme.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.help_outline,
                      color: AppTheme.mutedForeground,
                      size: 24,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Having trouble finding the email?',
                      style: AppTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHelpItem('Check your spam or junk folder'),
                        const SizedBox(height: 8),
                        _buildHelpItem('Make sure you entered the correct email'),
                        const SizedBox(height: 8),
                        _buildHelpItem('Wait a few minutes for delivery'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Back link
              TextButton.icon(
                onPressed: _handleBack,
                icon: const Icon(Icons.arrow_back, size: 16),
                label: const Text('Back to Sign In'),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHelpItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '• ',
          style: AppTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.mutedForeground,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: AppTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.mutedForeground.withOpacity(0.8),
            ),
          ),
        ),
      ],
    );
  }
}

