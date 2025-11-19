/// App Router Configuration
/// 
/// Navigation setup using go_router
/// Based on navigation.md flow

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/landing_page.dart';
import '../../features/auth/presentation/pages/start_page.dart';
import '../../features/auth/presentation/pages/registration_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/verification_page.dart';
import '../../features/home/presentation/pages/home_page.dart';

/// App routes configuration
/// 
/// Navigation flow:
/// 1. landing_page.html → start_page.html
/// 2. start_page.html → registration.html OR registered.html
/// 3. registration.html → verification.html → registered.html → home_page.html
/// 4. registered.html → home_page.html (direct login)
/// 5. home_page.html → create_session.html OR join_session.html
/// 
/// Reference: architecture/navigation.md
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'landing',
      builder: (context, state) => const LandingPage(),
    ),
    GoRoute(
      path: '/start',
      name: 'start',
      builder: (context, state) => const StartPage(),
    ),
    GoRoute(
      path: '/registration',
      name: 'registration',
      builder: (context, state) => const RegistrationPage(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/verification',
      name: 'verification',
      builder: (context, state) {
        final email = state.uri.queryParameters['email'];
        return VerificationPage(email: email);
      },
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) {
        // Import HomePage
        return const HomePage();
      },
    ),
    GoRoute(
      path: '/create-session',
      name: 'create-session',
      builder: (context, state) {
        // TODO: Implement CreateSessionPage based on create_session.html
        return const Scaffold(
          body: Center(child: Text('Create Session Page')),
        );
      },
    ),
    GoRoute(
      path: '/join-session',
      name: 'join-session',
      builder: (context, state) {
        // TODO: Implement JoinSessionPage based on join_session.html
        return const Scaffold(
          body: Center(child: Text('Join Session Page')),
        );
      },
    ),
    GoRoute(
      path: '/tasting',
      name: 'tasting',
      builder: (context, state) {
        // TODO: Implement TastingPage based on coffee_tasting.html
        return const Scaffold(
          body: Center(child: Text('Tasting Page')),
        );
      },
    ),
    GoRoute(
      path: '/results',
      name: 'results',
      builder: (context, state) {
        // TODO: Implement ResultsPage based on tasting_result.html
        return const Scaffold(
          body: Center(child: Text('Results Page')),
        );
      },
    ),
    GoRoute(
      path: '/reset-password',
      name: 'reset-password',
      builder: (context, state) {
        // TODO: Implement ResetPasswordPage based on reset_password.html
        return const Scaffold(
          body: Center(child: Text('Reset Password Page')),
        );
      },
    ),
  ],
);

