import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'ui/theme/app_theme.dart';
import 'ui/screens/onboarding/welcome_screen.dart';
import 'ui/screens/main_navigation_screen.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  runApp(const MusicReelsApp());
}

class MusicReelsApp extends StatelessWidget {
  const MusicReelsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Music Reels',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const WelcomeScreen(),
        routes: {
          '/main': (context) => const MainNavigationScreen(),
        },
    );
  }
}

