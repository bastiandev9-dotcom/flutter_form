import 'package:flutter/material.dart';

import 'screens/register_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const FlutterFormApp());
}

class FlutterFormApp extends StatelessWidget {
  const FlutterFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Form',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      home: const RegisterScreen(),
    );
  }
}
