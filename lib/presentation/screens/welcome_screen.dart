import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spendwise/constants/colors.dart';
import 'package:spendwise/constants/paths.dart';
import 'package:spendwise/presentation/screens/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _navigateToLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 120.0.h),
              ClipOval(
                child: Container(
                  width: 60.0.w,
                  height: 60.0.w,
                  color: AppColors.primary,
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(6.0.w),
                  child: SvgPicture.asset(
                    AppPaths.logo,
                    width: 60.0.w,
                    height: 60.0.h,
                    colorFilter: ColorFilter.mode(
                      AppColors.light,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15.0.h),
              Text(
                'Welcome to,',
                style: TextStyle(
                  fontSize: 24.0.sp,
                  fontWeight: FontWeight.normal,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 2.0.h),
              Text(
                'Spendwise',
                style: TextStyle(
                  fontSize: 42.0.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 16.0.h),
              Text(
                'Your personal finance manger for your daily expenses',
                style: TextStyle(
                  fontSize: 14.0.sp,
                  fontWeight: FontWeight.normal,
                  color: AppColors.primary,
                  fontFamily: 'sans-serif',
                ),
              ),
              SizedBox(height: 16.0.h),
              Text(
                'Lets Get Started.',
                style: TextStyle(
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.normal,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 16.0.h),
              // Google Sign In Button
              SizedBox(
                width: double.infinity,
                height: 50.0.h,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.tertiary, width: 1.0.w),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.0.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.google,
                        size: 20.0.sp,
                        color: AppColors.tertiary,
                      ),
                      SizedBox(width: 10.0.w),
                      Text(
                        'Continue with Google',
                        style: TextStyle(
                          fontSize: 14.0.sp,
                          fontWeight: FontWeight.normal,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.0.h),
              // Email Sign In Button
              SizedBox(
                width: double.infinity,
                height: 50.0.h,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.tertiary, width: 1.0.w),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.0.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.mail, size: 20.0.sp, color: AppColors.primary),
                      SizedBox(width: 10.0.w),
                      Text(
                        'Continue with Email',
                        style: TextStyle(
                          fontSize: 14.0.sp,
                          fontWeight: FontWeight.normal,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.0.h),
              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Already Have an Account? ',
                    style: TextStyle(
                      fontSize: 14.0.sp,
                      fontWeight: FontWeight.normal,
                      color: AppColors.primary,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _navigateToLogin(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 14.0.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.0.h),
            ],
          ),
        ),
      ),
    );
  }
}
