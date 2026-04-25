import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/core/theme/app_theme.dart';
import 'package:cradlely/main.dart';

/// Sign-in page for user authentication
class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignIn = true;
  bool _loading = false;
  String? _error;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleAuth() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // In the MVP, we'll simulate authentication locally
      // In a real app, this would make an API call to the backend
      await Future.delayed(const Duration(seconds: 1));

      // For MVP, we'll just authenticate the user locally
      final userBox = Hive.box(HiveBoxes.user);
      userBox.put('authenticated', true);
      userBox.put('email', _emailController.text);
      userBox.put('created_at', DateTime.now().millisecondsSinceEpoch);

      // Navigate to onboarding or dashboard
      if (mounted) {
        final onboardingBox = Hive.box(HiveBoxes.onboarding);
        final hasCompletedOnboarding = onboardingBox.get('completed', defaultValue: false) as bool;

        if (hasCompletedOnboarding) {
          context.go(AppRoutes.recoveryDashboard);
        } else {
          context.go(AppRoutes.onboardingWelcome);
        }
      }
    } catch (e) {
      setState(() {
        _error = 'Authentication failed. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  void _toggleAuthMode() {
    setState(() {
      _isSignIn = !_isSignIn;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo and app name
                Icon(
                  Icons.spa_outlined, 
                  size: 64, 
                  color: theme.colorScheme.primary
                ),
                const SizedBox(height: 16),
                Text(
                  'Cradlely',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Your postpartum wellness companion',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 48),
                
                // Auth mode toggle
                Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (!_isSignIn) _toggleAuthMode();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: _isSignIn 
                                  ? theme.colorScheme.primary 
                                  : Colors.transparent,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                bottomLeft: Radius.circular(16),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Sign In',
                                style: TextStyle(
                                  color: _isSignIn 
                                      ? theme.colorScheme.onPrimary 
                                      : theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (_isSignIn) _toggleAuthMode();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: !_isSignIn 
                                  ? theme.colorScheme.primary 
                                  : Colors.transparent,
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(16),
                                bottomRight: Radius.circular(16),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Sign Up',
                                style: TextStyle(
                                  color: !_isSignIn 
                                      ? theme.colorScheme.onPrimary 
                                      : theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                
                // Auth form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          hintText: 'your@email.com',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@') || !value.contains('.')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                        obscureText: true,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _handleAuth(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Error message
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: TextStyle(
                      color: theme.colorScheme.error,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                ],
                
                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _handleAuth,
                    child: _loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(),
                          )
                        : Text(_isSignIn ? 'Sign In' : 'Sign Up'),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Skip for now (guest mode) button
                TextButton(
                  onPressed: _loading
                      ? null
                      : () {
                          // Set up guest mode
                          final userBox = Hive.box(HiveBoxes.user);
                          userBox.put('authenticated', true);
                          userBox.put('guest', true);
                          
                          // Navigate to onboarding
                          context.go(AppRoutes.onboardingWelcome);
                        },
                  child: const Text('Continue as Guest'),
                ),
                const SizedBox(height: 24),
                
                // Terms and privacy
                Text(
                  'By continuing, you agree to our Terms of Service and Privacy Policy',
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
