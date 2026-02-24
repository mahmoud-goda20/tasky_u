import 'package:flutter/material.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/theme/dark_theme.dart';
import 'package:tasky_u/core/theme/light_theme.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/screens/main_screen.dart';
import 'package:tasky_u/screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PreferencesManeger().init();

  ThemeController().init();

  String? username = PreferencesManeger().getString("username");

  runApp(MainApp(username: username));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.username});

  final String? username;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: value,
          home: username == null ? WelcomeScreen() : const MainScreen(),
        );
      },
    );
  }
}
