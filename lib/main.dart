import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/learning_provider.dart';
import 'utils/app_theme.dart';
import 'screens/home_page.dart';
import 'screens/lesson_detail_builder.dart';
import 'screens/simulator_page.dart';
import 'screens/exercise_page.dart';
import 'screens/challenge_page.dart';
import 'screens/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AssemblyLanguageApp());
}

class AssemblyLanguageApp extends StatelessWidget {
  const AssemblyLanguageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LearningProvider()..initialize(),
      child: Consumer<LearningProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: '汇编语言学习',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            initialRoute: '/',
            onGenerateRoute: (settings) {
              switch (settings.name) {
                case '/':
                  return MaterialPageRoute(builder: (context) => const HomePage());
                case '/lesson_detail':
                  final args = settings.arguments as Map<String, dynamic>?;
                  final lessonId = args?['lessonId'] as String?;
                  return MaterialPageRoute(
                    builder: (context) => LessonDetailPageBuilder(lessonId: lessonId),
                  );
                case '/simulator':
                  return MaterialPageRoute(builder: (context) => const SimulatorPage());
                case '/exercise_page':
                  final args = settings.arguments as Map<String, dynamic>?;
                  final lessonId = args?['lessonId'] as String? ?? '';
                  return MaterialPageRoute(
                    builder: (context) => ExercisePage(lessonId: lessonId),
                  );
                case '/challenge_page':
                  return MaterialPageRoute(builder: (context) => const ChallengePage());
                case '/profile_page':
                  return MaterialPageRoute(builder: (context) => const ProfilePage());
                default:
                  return MaterialPageRoute(builder: (context) => const HomePage());
              }
            },
          );
        },
      ),
    );
  }
}