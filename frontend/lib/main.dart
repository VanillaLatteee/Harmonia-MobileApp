import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:frontend/flowfamily/1_signupfams.dart';
import '1_splashscreen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Harmonia',
      theme: ThemeData(
        primaryColor: const Color(0xFF7A95AF),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF7A95AF),
          secondary: const Color(0xFFA5B8CE),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFA5B8CE),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 12,
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        // '/welcome': (context) => const WelcomeScreen(),
        // '/flowparent': (context) => const SignupParentPage(),
        '/flowfamily': (context) => const SignupFamilyPage()
        // '/login': (context) => const LoginScreen(), // Uncomment this line
        // '/phone_verification': (context) {
        //   // Placeholder email, nanti diganti saat navigasi dengan nilai sebenarnya
        //   return const PhoneVerificationScreen(userEmail: '');
        // },
        // '/workout-report': (context) => const WorkoutReportScreen(),
        // '/medicine-report': (context) => const MedicineReportScreen(),
      },
    );
  }
}
