import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spendwise/presentation/blocs/auth/auth_bloc.dart';
import 'package:spendwise/presentation/blocs/auth/auth_event.dart';
import 'package:spendwise/presentation/blocs/auth/auth_state.dart';
import 'package:spendwise/presentation/screens/welcome_screen.dart';
import 'package:spendwise/presentation/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger auth check when splash loads
    // Small delay to show splash screen
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<AuthBloc>().add(AppStarted());
      }
    });
  }

  void _navigateToScreen(Widget screen) {
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      // Only listen when state is not loading
      listenWhen: (previous, current) => current is! AuthLoading,
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          // User is logged in, go to home screen
          _navigateToScreen(const HomeScreen());
        } else if (state is AuthUnauthenticated) {
          // User is not logged in, go to login screen
          _navigateToScreen(const WelcomeScreen());
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF213448),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Name - SpendWise
              const Text(
                'SpendWise',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ),
              const SizedBox(height: 48),
              // Loading Indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
