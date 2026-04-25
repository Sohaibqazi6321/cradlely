import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/features/auth/presentation/pages/sign_in_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_welcome_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_demographics_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_medical_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_support_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_goals_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_preferences_page.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_summary_page.dart';
import 'package:cradlely/features/recovery/presentation/pages/recovery_dashboard_page.dart';
import 'package:cradlely/main.dart';

/// Routes used throughout the app
class AppRoutes {
  static const String splash = '/';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String onboardingWelcome = '/onboarding';
  static const String onboardingDemographics = '/onboarding/demographics';
  static const String onboardingMedical = '/onboarding/medical';
  static const String onboardingSupport = '/onboarding/support';
  static const String onboardingGoals = '/onboarding/goals';
  static const String onboardingPreferences = '/onboarding/preferences';
  static const String onboardingSummary = '/onboarding/summary';
  static const String recoveryDashboard = '/dashboard';
  static const String profile = '/profile';
  static const String settings = '/settings';
}

/// Provider for the app router
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingWelcome,
        builder: (context, state) => const OnboardingWelcomePage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingDemographics,
        builder: (context, state) => const OnboardingDemographicsPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingMedical,
        builder: (context, state) => const OnboardingMedicalPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingSupport,
        builder: (context, state) => const OnboardingSupportPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingGoals,
        builder: (context, state) => const OnboardingGoalsPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPreferences,
        builder: (context, state) => const OnboardingPreferencesPage(),
      ),
      GoRoute(
        path: AppRoutes.onboardingSummary,
        builder: (context, state) => const OnboardingSummaryPage(),
      ),
      GoRoute(
        path: AppRoutes.recoveryDashboard,
        builder: (context, state) => const RecoveryDashboardPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
    ],
    redirect: (context, state) {
      // Check if user is authenticated and has completed onboarding
      final onboardingBox = Hive.box(HiveBoxes.onboarding);
      final userBox = Hive.box(HiveBoxes.user);
      
      final hasCompletedOnboarding = onboardingBox.get('completed', defaultValue: false) as bool;
      final isAuthenticated = userBox.get('authenticated', defaultValue: false) as bool;
      
      // If user is on a path that requires authentication but is not authenticated
      final isAuthRoute = state.matchedLocation == AppRoutes.signIn || 
                          state.matchedLocation == AppRoutes.signUp;
      
      // If user is on a path that requires onboarding but has not completed it
      final isOnboardingRoute = state.matchedLocation.startsWith('/onboarding');
      
      // If user is authenticated and has completed onboarding, redirect to dashboard
      if (isAuthenticated && hasCompletedOnboarding && 
          (isAuthRoute || isOnboardingRoute)) {
        return AppRoutes.recoveryDashboard;
      }
      
      // If user is authenticated but has not completed onboarding, redirect to onboarding
      if (isAuthenticated && !hasCompletedOnboarding && !isOnboardingRoute) {
        return AppRoutes.onboardingWelcome;
      }
      
      // If user is not authenticated and not on an auth route, redirect to sign in
      if (!isAuthenticated && !isAuthRoute && state.matchedLocation != AppRoutes.splash) {
        return AppRoutes.signIn;
      }
      
      // Allow the current route
      return null;
    },
  );
});

/// Splash screen shown on app startup
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      final onboardingBox = Hive.box(HiveBoxes.onboarding);
      final userBox = Hive.box(HiveBoxes.user);
      
      final hasCompletedOnboarding = onboardingBox.get('completed', defaultValue: false) as bool;
      final isAuthenticated = userBox.get('authenticated', defaultValue: false) as bool;
      
      if (isAuthenticated && hasCompletedOnboarding) {
        context.go(AppRoutes.recoveryDashboard);
      } else if (isAuthenticated && !hasCompletedOnboarding) {
        context.go(AppRoutes.onboardingWelcome);
      } else {
        context.go(AppRoutes.signIn);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo
            Icon(
              Icons.spa_outlined,
              size: 80,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
            const SizedBox(height: 24),
            Text(
              'Nurturea',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your postpartum wellness companion',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 48),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder for the Profile page
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: const Center(
        child: Text('Profile Page - Coming Soon'),
      ),
    );
  }
}

/// Placeholder for the Settings page
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: const Center(
        child: Text('Settings Page - Coming Soon'),
      ),
    );
  }
}
