import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/counselor_dashboard.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Force portrait orientation for mobile
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const CounselorApp());
}

class CounselorApp extends StatelessWidget {
  const CounselorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counselor Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: const CardThemeData(elevation: 2),
        // Mobile-optimized theme
        appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
        // Optimize touch targets for mobile
        materialTapTargetSize: MaterialTapTargetSize.padded,
      ),
      // Since login is already implemented, directly show dashboard
      home: const CounselorDashboard(),
    );
  }
}
