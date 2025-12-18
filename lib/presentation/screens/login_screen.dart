import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spendwise/constants/colors.dart';
import 'package:spendwise/presentation/blocs/auth/auth_bloc.dart';
import 'package:spendwise/presentation/blocs/auth/auth_event.dart';
import 'package:spendwise/presentation/blocs/auth/auth_state.dart';
import 'package:spendwise/presentation/screens/register_screen.dart';
import 'package:spendwise/presentation/screens/home_screen.dart';
import 'package:spendwise/presentation/widgets/app_layout.dart';
import 'package:spendwise/presentation/widgets/button.dart';
import 'package:spendwise/presentation/widgets/text_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _handleLogin(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      // Dispatch login event to bloc
      context.read<AuthBloc>().add(
        LoginRequest(
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );
    }
  }

  void _navigateToRegister(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          // Navigate to home screen on successful login
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else if (state is AuthError) {
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: AppLayout(
        showBackButton: true,
        header: 'Login',
        subHeader:
            'Login to your account to continue and manage your finances.',
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoading;

            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.0.h),
                    // Email Field
                    TextInputField(
                      label: 'Email',
                      icon: Icon(Icons.email, color: AppColors.tertiary),
                      hint: 'Ex: example@gmail.com',
                      controller: emailController,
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
                    SizedBox(height: 16.0.h),
                    // Password Field
                    TextInputField(
                      label: 'Password',
                      hint: '********',
                      icon: Icon(Icons.lock, color: AppColors.tertiary),
                      controller: passwordController,
                      obscureText:
                          true, // This enables password visibility toggle
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: TextButton(
                        onPressed: () {
                          // Handle forgot password
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 12.0.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    // Login Button
                    SizedBox(height: 24.0.h),
                    Button(
                      label: isLoading ? 'Logging in...' : 'Login',
                      onPressed: isLoading ? null : () => _handleLogin(context),
                      variant: ButtonVariant.filled,
                      fontSize: 16.0.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 16.0.h),
                    Button(
                      label: 'Continue with Google',
                      onPressed: () {},
                      variant: ButtonVariant.outlined,
                      prefixIcon: FaIcon(
                        FontAwesomeIcons.google,
                        size: 20.0.sp,
                        color: AppColors.tertiary,
                      ),
                    ),
                    SizedBox(height: 16.0.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Don\'t have an account? ',
                          style: TextStyle(
                            fontSize: 14.0.sp,
                            fontWeight: FontWeight.normal,
                            color: AppColors.primary,
                          ),
                        ),
                        TextButton(
                          onPressed: () => {_navigateToRegister(context)},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Register',
                            style: TextStyle(
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Forgot Password Link
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
