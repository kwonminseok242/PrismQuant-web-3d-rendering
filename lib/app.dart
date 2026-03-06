import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/main_screen.dart';

class PrismQuantApp extends StatelessWidget {
  const PrismQuantApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrismQuant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainScreen(),
    );
  }
}
