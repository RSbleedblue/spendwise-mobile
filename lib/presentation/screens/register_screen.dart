import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spendwise/constants/colors.dart';
import 'package:spendwise/presentation/widgets/app_layout.dart';
import 'package:spendwise/presentation/widgets/button.dart';
import 'package:spendwise/presentation/widgets/text_input_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {}
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      showBackButton: true,
      header: 'Register',
      subHeader: 'Create an account to continue and manage your finances.',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            SizedBox(height: 24.0.h),
            TextInputField(
              label: 'Email',
              hint: 'Ex: abc@gmail.com',
              icon: Icon(Icons.email, color: AppColors.tertiary),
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
            TextInputField(
              label: 'Name',
              hint: 'Ex: John Doe',
              icon: Icon(Icons.person, color: AppColors.tertiary),
              controller: nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: 16.0.h),
            TextInputField(
              label: 'Password',
              hint: '********',
              icon: Icon(Icons.lock, color: AppColors.tertiary),
              controller: passwordController,
              obscureText: true,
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
            SizedBox(height: 16.0.h),
            TextInputField(
              label: 'Confirm Password',
              hint: '********',
              icon: Icon(Icons.lock, color: AppColors.tertiary),
              controller: confirmPasswordController,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your confirm password';
                }
                if (value != passwordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            SizedBox(height: 24.0.h),
            Button(
              label: 'Register',
              onPressed: () => {_handleRegister()},
              variant: ButtonVariant.filled,
              fontSize: 16.0.sp,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
