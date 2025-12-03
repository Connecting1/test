import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/splash_screen.dart';
import 'providers/theme_provider.dart';
import 'providers/user_provider.dart';
import 'screens/ai_screen/knowledge_check_screen.dart';
import 'screens/ai_screen/first_explanation_screen.dart';
import 'screens/ai_screen/first_reflection_screen.dart';
import 'screens/ai_screen/ai_explanation_screen.dart';
import 'screens/ai_screen/second_explanation_screen.dart';
import 'screens/ai_screen/second_reflection_screen.dart';
import 'screens/ai_screen/evaluation_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final themeProvider = ThemeProvider();
  await themeProvider.loadTheme();

  runApp(MyApp(themeProvider: themeProvider));
}

class MyApp extends StatelessWidget {
  final ThemeProvider themeProvider;

  const MyApp({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (context) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Pludy',
            debugShowCheckedModeBanner: false,

            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: Colors.grey.shade50,

              colorScheme: ColorScheme.light(
                primary: Colors.black,
                secondary: Colors.grey.shade600,
                surface: Colors.white,
                error: Colors.redAccent,
                onPrimary: Colors.white,
                onSecondary: Colors.white,
                onSurface: Colors.black,
                onError: Colors.white,
                outline: Colors.grey.shade400,
                primaryContainer: Colors.grey.shade100,
                onPrimaryContainer: Colors.black,
              ),

              appBarTheme: AppBarTheme(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                elevation: 2,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                ),
              ),

              outlinedButtonTheme: OutlinedButtonThemeData(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: BorderSide(color: Colors.black, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                ),
              ),

              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: Colors.grey.shade900,

              colorScheme: ColorScheme.dark(
                primary: Colors.white,
                secondary: Colors.grey.shade400,
                surface: Colors.grey.shade800,
                error: Colors.redAccent,
                onPrimary: Colors.black,
                onSecondary: Colors.black,
                onSurface: Colors.white,
                onError: Colors.black,
                outline: Colors.grey.shade600,
                primaryContainer: Colors.grey.shade700,
                onPrimaryContainer: Colors.white,
              ),

              appBarTheme: AppBarTheme(
                backgroundColor: Colors.grey.shade900,
                foregroundColor: Colors.white,
                elevation: 2,
                centerTitle: true,
              ),

              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                ),
              ),

              outlinedButtonTheme: OutlinedButtonThemeData(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                ),
              ),

              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade600),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade600),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white, width: 2),
                ),
                filled: true,
                fillColor: Colors.grey.shade800,
              ),
            ),

            home: SplashScreen(),
            routes: {'/home': (context) => const MainNavigationScreen()},
            onGenerateRoute: (settings) {
              final args = settings.arguments as Map<String, dynamic>?;

              switch (settings.name) {
                case '/knowledge_check':
                  return MaterialPageRoute(
                    builder:
                        (context) => KnowledgeCheckScreen(
                          concept: args!['concept'],
                          roomId: args['roomId'],
                        ),
                  );

                case '/first_explanation':
                  return MaterialPageRoute(
                    builder:
                        (context) => FirstExplanationScreen(
                          concept: args!['concept'],
                          roomId: args['roomId'],
                        ),
                  );

                case '/first_reflection':
                  return MaterialPageRoute(
                    builder:
                        (context) => FirstReflectionScreen(
                          concept: args!['concept'],
                          roomId: args['roomId'],
                          explanation: args['explanation'],
                        ),
                  );

                case '/ai_explanation':
                  return MaterialPageRoute(
                    builder:
                        (context) => AIExplanationScreen(
                          roomId: args!['roomId'],
                          concept: args['concept'],
                          explanation: args['explanation'],
                          reflection: args['reflection'],
                        ),
                  );

                case '/second_explanation':
                  return MaterialPageRoute(
                    builder:
                        (context) => SecondExplanationScreen(
                          concept: args!['concept'],
                          roomId: args['roomId'],
                          firstExplanation: args['firstExplanation'],
                          firstReflection: args['firstReflection'],
                        ),
                  );

                case '/second_reflection':
                  return MaterialPageRoute(
                    builder:
                        (context) => SecondReflectionScreen(
                          concept: args!['concept'],
                          roomId: args['roomId'],
                          firstExplanation: args['firstExplanation'],
                          firstReflection: args['firstReflection'],
                          secondExplanation: args['secondExplanation'],
                        ),
                  );

                case '/evaluation':
                  return MaterialPageRoute(
                    builder:
                        (context) => EvaluationScreen(
                          roomId: args!['roomId'],
                          concept: args['concept'],
                          firstExplanation: args['firstExplanation'],
                          firstReflection: args['firstReflection'],
                          secondExplanation: args['secondExplanation'],
                          secondReflection: args['secondReflection'],
                        ),
                  );
              }

              return null;
            },
          );
        },
      ),
    );
  }
}
