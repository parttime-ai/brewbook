/// Home Page - Main Hub
/// 
/// Reference: concept/home_page.html
/// 
/// Navigation:
/// - Create Session → create_session.html
/// - Join Session → join_session.html
/// - My Tasting Notes → tasting_result.html

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/widgets/action_card.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../theme/app_theme.dart';
import '../../../../core/di/injection_container.dart';
import '../../../auth/domain/repositories/user_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _displayName;

  @override
  void initState() {
    super.initState();
    _loadUserDisplayName();
  }

  Future<void> _loadUserDisplayName() async {
    try {
      final authUser = Supabase.instance.client.auth.currentUser;
      if (authUser != null) {
        final userRepo = getIt.get<IUserRepository>();
        final user = await userRepo.findById(authUser.id);
        if (mounted) {
          setState(() {
            _displayName = user?.displayName ?? 'User';
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _displayName = 'User';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _displayName = 'User';
        });
      }
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    final greeting = _getGreeting();
    final displayName = _displayName ?? 'User';
    return Scaffold(
      backgroundColor: AppTheme.cleanBeige,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$greeting, $displayName',
                          style: AppTheme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.darkRoast,
                            fontFamily: AppTheme.fontSans,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Ready to explore new flavors?',
                          style: AppTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      // Notifications
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            const Center(
                              child: Icon(
                                Icons.notifications_outlined,
                                color: AppTheme.darkRoast,
                                size: 20,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Profile
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            'https://storage.googleapis.com/uxpilot-auth.appspot.com/avatars/avatar-2.jpg',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.person);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Primary Actions
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),

                    // Start New Tasting Session
                    ActionCard(
                      title: 'Start New Tasting Session',
                      subtitle: 'Begin a new tasting with friends or solo',
                      icon: Icons.coffee,
                      backgroundColor: AppTheme.accentCopper,
                      onTap: () => context.push('/create-session'),
                    ),

                    const SizedBox(height: 12),

                    // Join a Session
                    ActionCard(
                      title: 'Join a Session',
                      subtitle: 'Enter or scan a session code',
                      icon: Icons.qr_code_scanner,
                      backgroundColor: Colors.white,
                      textColor: AppTheme.darkRoast,
                      iconBackgroundColor: AppTheme.accentCopper.withOpacity(0.1),
                      iconColor: AppTheme.accentCopper,
                      onTap: () => context.push('/join-session'),
                    ),

                    const SizedBox(height: 12),

                    // My Tasting Notes
                    ActionCard(
                      title: 'My Tasting Notes',
                      subtitle: 'Logged tastings & scores',
                      icon: Icons.notes,
                      backgroundColor: Colors.white,
                      textColor: AppTheme.darkRoast,
                      iconBackgroundColor: AppTheme.accentCopper.withOpacity(0.1),
                      iconColor: AppTheme.accentCopper,
                      onTap: () => context.push('/results'),
                    ),

                    const SizedBox(height: 32),

                    // Quick Insights Section
                    Text(
                      'Quick Insights',
                      style: AppTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkRoast,
                        fontFamily: AppTheme.fontSans,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Recent Coffees Widget
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Recent Coffees',
                                style: AppTheme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.darkRoast,
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  'View All',
                                  style: AppTheme.textTheme.bodySmall?.copyWith(
                                    color: AppTheme.accentCopper,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 120,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                _buildCoffeeCard('Ethiopian Yirgacheffe', 'Light Roast'),
                                const SizedBox(width: 12),
                                _buildCoffeeCard('Colombian Supremo', 'Medium Roast'),
                                const SizedBox(width: 12),
                                _buildCoffeeCard('Brazilian Santos', 'Dark Roast'),
                                const SizedBox(width: 12),
                                _buildCoffeeCard('Kenyan AA', 'Medium Roast'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100), // Space for bottom nav
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', true),
                _buildNavItem(Icons.people, 'Sessions', false),
                _buildNavItem(Icons.bar_chart, 'Insights', false),
                _buildNavItem(Icons.person, 'Profile', false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCoffeeCard(String name, String roast) {
    return SizedBox(
      width: 112,
      child: Column(
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              color: AppTheme.coffeeBrown.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radius),
            ),
            child: const Icon(
              Icons.coffee,
              color: AppTheme.coffeeBrown,
              size: 48,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: AppTheme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.darkRoast,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            roast,
            style: AppTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppTheme.accentCopper : AppTheme.mutedForeground,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTheme.textTheme.bodySmall?.copyWith(
                color: isActive ? AppTheme.accentCopper : AppTheme.mutedForeground,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

