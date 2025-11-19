/// App Router Configuration
/// 
/// Navigation setup using go_router
/// Based on navigation.md flow

import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/landing_page.dart';
import '../../features/auth/presentation/pages/start_page.dart';
import '../../features/auth/presentation/pages/registration_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/verification_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/session/presentation/pages/create_session_page.dart';
import '../../features/session/presentation/pages/session_settings_page.dart';
import '../../features/session/presentation/pages/group_session_settings_page.dart';
import '../../features/session/presentation/pages/join_session_page.dart';
import '../../features/tasting/presentation/pages/coffee_tasting_page.dart';
import '../../features/tasting/presentation/pages/tasting_completed_page.dart';
import '../../features/tasting/presentation/pages/tasting_results_page.dart';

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
      builder: (context, state) => const CreateSessionPage(),
    ),
    GoRoute(
      path: '/session-settings',
      name: 'session-settings',
      builder: (context, state) => const SessionSettingsPage(),
    ),
    GoRoute(
      path: '/group-session-settings',
      name: 'group-session-settings',
      builder: (context, state) => const GroupSessionSettingsPage(),
    ),
    GoRoute(
      path: '/join-session',
      name: 'join-session',
      builder: (context, state) => const JoinSessionPage(),
    ),
    GoRoute(
      path: '/tasting',
      name: 'tasting',
      builder: (context, state) => const CoffeeTastingPage(),
    ),
    GoRoute(
      path: '/tasting-completed',
      name: 'tasting-completed',
      builder: (context, state) => const TastingCompletedPage(),
    ),
    GoRoute(
      path: '/results',
      name: 'results',
      builder: (context, state) => const TastingResultsPage(),
    ),
    GoRoute(
      path: '/reset-password',
      name: 'reset-password',
      builder: (context, state) => const ResetPasswordPage(),
    ),
  ],
);

