import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nurturea/core/router/app_router.dart';
import 'package:nurturea/core/theme/app_theme.dart';
import 'package:nurturea/features/onboarding/domain/providers/onboarding_provider.dart';

/// Provider to check if the app is initialized and ready to use
final appInitializedProvider = Provider<bool>((ref) {
  // This will be used to track app initialization status
  // For the MVP, we'll just return true
  return true;
});

/// Provider to check if dark mode is enabled
final darkModeProvider = StateProvider<bool>((ref) {
  // For the MVP, we'll use the system theme
  return false;
});

/// Main app container widget that sets up providers and state
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize onboarding state from storage if available
    ref.read(onboardingProvider.notifier).loadFromStorage();
    
    // Get the router from provider
    final router = ref.watch(appRouterProvider);
    
    // Return the root widget with MaterialApp.router
    return MaterialApp.router(
      title: 'Nurturea',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}