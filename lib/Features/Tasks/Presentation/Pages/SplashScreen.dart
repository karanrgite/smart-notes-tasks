import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../Core/Constants/AppConstants.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';
import 'HomeScreen.dart';  // ✅ CORRECT IMPORT (same folder)

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF2196F3),
      body: SafeArea(
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final iconSize = ResponsiveHelper.getResponsiveValue<double>(
                  context: context,
                  mobile: 80,
                  tablet: 100,
                  desktop: 120
              );

              final titleSize = ResponsiveHelper.getResponsiveValue<double>(
                  context: context,
                  mobile: 24,
                  tablet: 32,
                  desktop: 40
              );

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ✅ ICON ONLY (task_alt_rounded - SAME AS BEFORE)
                  Container(
                    padding: EdgeInsets.all(ResponsiveHelper.isMobile(context) ? 20 : 30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.task_alt_rounded,  // ✅ ICON (no image)
                      size: iconSize,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.isMobile(context) ? 24 : 32),

                  // App name
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Subtitle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Organize your tasks efficiently',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 60),

                  // Loading spinner
                  const SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
