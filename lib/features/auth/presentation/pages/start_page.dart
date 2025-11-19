/// Start Page - Authentication Entry Point
/// 
/// Reference: concept/start_page.html
/// 
/// Navigation:
/// - Sign Up → registration.html
/// - Log In → registered.html (login page)

import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../theme/app_theme.dart';
import 'package:go_router/go_router.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    // Navigate to dedicated login page
    context.push('/login');
  }

  void _handleSignUp() {
    context.push('/registration');
  }

  void _handleForgotPassword() {
    // TODO: Navigate to reset password
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cleanBeige,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),

                // Logo
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppTheme.accentCopper,
                      borderRadius: BorderRadius.circular(AppTheme.radius * 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.accentCopper.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.coffee,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Title
                Text(
                  'Welcome to BrewBook',
                  textAlign: TextAlign.center,
                  style: AppTheme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkRoast,
                  ),
                ),

                const SizedBox(height: 8),

                // Subtitle
                Text(
                  'Create an account or sign in to continue',
                  textAlign: TextAlign.center,
                  style: AppTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.mutedForeground.withOpacity(0.7),
                  ),
                ),

                const SizedBox(height: 48),

                // Email field
                AppTextField(
                  label: 'Email Address',
                  hintText: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Password field
                AppTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  required: true,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                      color: AppTheme.mutedForeground,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // Login button - navigates to login page
                PrimaryButton(
                  text: 'Log In',
                  onPressed: _handleLogin,
                  icon: Icons.login,
                ),

                const SizedBox(height: 16),

                // Sign up button
                SecondaryButton(
                  text: 'Create Account',
                  onPressed: _handleSignUp,
                ),

                const SizedBox(height: 32),

                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: AppTheme.border)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: AppTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.mutedForeground,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppTheme.border)),
                  ],
                ),

                const SizedBox(height: 32),

                // Google sign in button
                OutlinedButton.icon(
                  onPressed: () {
                    // TODO: Implement Google sign in
                  },
                  icon: const Icon(Icons.g_mobiledata, size: 24),
                  label: const Text('Continue with Google'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.darkRoast,
                    side: const BorderSide(color: AppTheme.border),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Forgot password link
                Center(
                  child: TextButton(
                    onPressed: _handleForgotPassword,
                    child: Text(
                      'Forgot your password?',
                      style: AppTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.accentCopper,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Terms and privacy
                Text(
                  'By continuing, you agree to the Terms & Privacy Policy',
                  textAlign: TextAlign.center,
                  style: AppTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.mutedForeground.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

