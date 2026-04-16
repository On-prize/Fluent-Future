import 'package:englishlms/presentation/auth/login_screen.dart';
import 'package:englishlms/presentation/auth/register_screen.dart';
import 'package:englishlms/presentation/home/main_shell.dart';
import 'package:englishlms/presentation/splash/college_assessment_screen.dart';
import 'package:englishlms/presentation/splash/level_splash_screen.dart';
import 'package:englishlms/presentation/splash/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Duolingo Clone',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name) {
          case '/':
            page = const SplashScreen();
            break;
          case '/login':
            page = const LoginScreen();
            break;
          case '/register':
            page = const RegisterScreen();
            break;
          case '/levelSplash':
            page = const LevelSplashScreen();
            break;
          case '/home':
            page = const MainShell();
            break;
          case '/collegeAssessment':
            page = const CollegeAssessmentScreen();
            break;
          default:
            page = const SplashScreen();
            break;
        }
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 250),
        );
      },
    );
  }
}
