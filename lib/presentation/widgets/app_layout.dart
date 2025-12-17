import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spendwise/constants/colors.dart';

/// AppLayout - Similar to React's Layout/Outlet component
///
/// This widget provides a common layout (with back button) that wraps
/// multiple screens. Just like React's <Outlet>, you pass the child content
/// and it gets rendered inside the layout.
///
/// Usage:
/// ```dart
/// AppLayout(
///   title: 'My Screen',
///   child: YourScreenContent(),
/// )
/// ```
class AppLayout extends StatelessWidget {
  final Widget child;
  final String? title;
  final String? header;
  final String? subHeader;
  final bool showBackButton;
  final List<Widget>? actions;

  const AppLayout({
    super.key,
    required this.child,
    this.title,
    this.header,
    this.subHeader,
    this.showBackButton = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Back button (automatically added by AppBar when there's a route to go back)
        automaticallyImplyLeading: showBackButton,
        leading: showBackButton
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        title: title != null
            ? Text(
                title!,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 20.0.sp,
                  fontWeight: FontWeight.bold,
                ),
              )
            : null,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: actions,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (header != null)
                Text(
                  header!,
                  style: TextStyle(
                    fontSize: 28.0.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              SizedBox(height: 8.0.h),
              if (subHeader != null)
                Text(
                  subHeader!,
                  style: TextStyle(
                    fontSize: 14.0.sp,
                    fontWeight: FontWeight.normal,
                    color: AppColors.primary,
                  ),
                ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
