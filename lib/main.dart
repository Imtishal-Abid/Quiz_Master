import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/constants/app_colors.dart';
import 'features/splash/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'features/quiz/providers/quiz_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// GLOBAL THEME CONTROLLER
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuizProvider()),
      ],
      child: const QuizMasterApp(),
    ),
  );
}

class QuizMasterApp extends StatelessWidget {
  const QuizMasterApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Quiz Master',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,

          // --- LIGHT THEME SETTINGS ---
          theme: ThemeData.light().copyWith(
            scaffoldBackgroundColor: AppColors.surfaceLight,
            primaryColor: AppColors.primary,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.primary,
              iconTheme: IconThemeData(color: Colors.white),
            ),
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              secondary: AppColors.accent,
              surface: Colors.white,
            ),
            cardColor: Colors.white,
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: AppColors.textDark),
              bodyLarge: TextStyle(color: AppColors.textDark),
            ),
          ),

          // --- DARK THEME SETTINGS ---
          darkTheme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: const Color(0xFF101216), // Deep rich black
            primaryColor: AppColors.primaryLight,
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1A1C23),
              iconTheme: IconThemeData(color: Colors.white),
            ),
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primaryLight,
              secondary: AppColors.accent,
              surface: Color(0xFF1A1C23), // Dark cards
            ),
            cardColor: const Color(0xFF1A1C23),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: Colors.white),
              bodyLarge: TextStyle(color: Colors.white),
            ),
          ),

          home: const SplashScreen(),
        );
      },
    );
  }
}
