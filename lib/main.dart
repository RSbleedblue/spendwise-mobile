import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spendwise/data/repository/auth_repository.dart';
import 'package:spendwise/presentation/blocs/auth/auth_bloc.dart';
import 'package:spendwise/presentation/screens/splash_screen.dart';

Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Provide AuthBloc to the entire app
      create: (context) => AuthBloc(authRepository: AuthRepository()),
      child: ScreenUtilInit(
        // Design size - adjust these to match your design
        designSize: const Size(375, 812), // iPhone X size (common design size)
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'Spendwise',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              // Set entire app background to white
              scaffoldBackgroundColor: Colors.white,
            ),
            home: const SplashScreen(),
            // Remove debug banner
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
