/// Registration Page
/// 
/// Reference: concept/registration.html
/// 
/// Navigation:
/// - Submit → verification.html
/// - Already have account? → registered.html (login)
/// - Back → start_page.html

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../theme/app_theme.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _obscurePassword = true;
  bool _isFormValid = false;
  String _passwordStrength = '';
  double _passwordStrengthValue = 0.0;
  Color _passwordStrengthColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_checkPasswordStrength);
    _nameController.addListener(_validateForm);
    _emailController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _checkPasswordStrength() {
    final password = _passwordController.text;
    int strength = 0;

    if (password.length >= 8) strength += 1;
    if (password.contains(RegExp(r'[a-z]')) && 
        password.contains(RegExp(r'[A-Z]'))) strength += 1;
    if (password.contains(RegExp(r'[0-9]'))) strength += 1;
    if (password.contains(RegExp(r'[^a-zA-Z0-9]'))) strength += 1;

    setState(() {
      if (password.isEmpty) {
        _passwordStrength = '';
        _passwordStrengthValue = 0.0;
        _passwordStrengthColor = Colors.grey;
      } else if (strength <= 1) {
        _passwordStrength = 'Weak';
        _passwordStrengthValue = 0.25;
        _passwordStrengthColor = AppTheme.destructive;
      } else if (strength <= 2) {
        _passwordStrength = 'Medium';
        _passwordStrengthValue = 0.5;
        _passwordStrengthColor = Colors.orange;
      } else {
        _passwordStrength = 'Strong';
        _passwordStrengthValue = 1.0;
        _passwordStrengthColor = Colors.green;
      }
      _validateForm();
    });
  }

  void _validateForm() {
    final nameValid = _nameController.text.trim().length >= 2;
    final emailValid = _emailController.text.contains('@') && 
                       _emailController.text.contains('.');
    final passwordValid = _passwordController.text.length >= 8;

    setState(() {
      _isFormValid = nameValid && emailValid && passwordValid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            // Navigate to verification page with email
            final email = _emailController.text.trim();
            context.push('/verification?email=${Uri.encodeComponent(email)}');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.destructive,
              ),
            );
          }
        },
        child: _RegistrationPageContent(
          formKey: _formKey,
          nameController: _nameController,
          emailController: _emailController,
          passwordController: _passwordController,
          obscurePassword: _obscurePassword,
          isFormValid: _isFormValid,
          passwordStrength: _passwordStrength,
          passwordStrengthValue: _passwordStrengthValue,
          passwordStrengthColor: _passwordStrengthColor,
          onTogglePassword: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
          onCheckPasswordStrength: _checkPasswordStrength,
          onValidateForm: _validateForm,
        ),
      ),
    );
  }
}

class _RegistrationPageContent extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final bool isFormValid;
  final String passwordStrength;
  final double passwordStrengthValue;
  final Color passwordStrengthColor;
  final VoidCallback onTogglePassword;
  final VoidCallback onCheckPasswordStrength;
  final VoidCallback onValidateForm;

  const _RegistrationPageContent({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.isFormValid,
    required this.passwordStrength,
    required this.passwordStrengthValue,
    required this.passwordStrengthColor,
    required this.onTogglePassword,
    required this.onCheckPasswordStrength,
    required this.onValidateForm,
  });

  @override
  State<_RegistrationPageContent> createState() => _RegistrationPageContentState();
}

class _RegistrationPageContentState extends State<_RegistrationPageContent> {
  void _handleSignUp() {
    if (widget.formKey.currentState!.validate() && widget.isFormValid) {
      context.read<AuthBloc>().add(
            AuthSignUpRequested(
              email: widget.emailController.text.trim(),
              password: widget.passwordController.text,
              displayName: widget.nameController.text.trim(),
            ),
          );
    }
  }

  void _handleLogin() {
    context.push('/login');
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        
        return Scaffold(
          backgroundColor: AppTheme.cleanBeige,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppTheme.darkRoast),
              onPressed: () => context.pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Form(
                key: widget.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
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
                          'Create Your Account',
                          textAlign: TextAlign.center,
                          style: AppTheme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.darkRoast,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Subtitle
                        Text(
                          'Join BrewBook and start your coffee journey',
                          textAlign: TextAlign.center,
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.mutedForeground.withOpacity(0.7),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Display Name field
                        AppTextField(
                          label: 'Display Name',
                          hintText: 'Enter your display name',
                          controller: widget.nameController,
                  keyboardType: TextInputType.name,
                  required: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your display name';
                    }
                    if (value.trim().length < 2) {
                      return 'Name must be at least 2 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                        // Email field
                        AppTextField(
                          label: 'Email Address',
                          hintText: 'Enter your email',
                          controller: widget.emailController,
                  keyboardType: TextInputType.emailAddress,
                  required: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                        // Password field
                        AppTextField(
                          label: 'Password',
                          hintText: 'Minimum 8 characters',
                          controller: widget.passwordController,
                          obscureText: widget.obscurePassword,
                          required: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              widget.obscurePassword ? Icons.visibility : Icons.visibility_off,
                              color: AppTheme.mutedForeground,
                            ),
                            onPressed: widget.onTogglePassword,
                          ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),

                        // Password strength indicator
                        if (widget.passwordController.text.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: widget.passwordStrengthValue,
                                  backgroundColor: Colors.grey[200],
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    widget.passwordStrengthColor,
                                  ),
                                  minHeight: 4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.passwordStrength,
                                style: AppTheme.textTheme.bodySmall?.copyWith(
                                  color: widget.passwordStrengthColor,
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 32),

                        // Sign Up button
                        PrimaryButton(
                          text: 'Sign Up',
                          onPressed: (widget.isFormValid && !isLoading) ? _handleSignUp : null,
                          icon: Icons.person_add,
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

                        // Google sign up button
                        OutlinedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.read<AuthBloc>().add(
                                        const AuthSignInWithGoogleRequested(),
                                      );
                                },
                          icon: const Icon(Icons.g_mobiledata, size: 24),
                          label: const Text('Sign up with Google'),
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

                        // Already have account link
                        Center(
                          child: TextButton(
                            onPressed: isLoading ? null : _handleLogin,
                            child: Text(
                              'Already have an account? Log In',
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
                          'By signing up, you agree to our Terms & Privacy Policy',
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
          },
        );
  }
}

