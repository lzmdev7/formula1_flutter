import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'services/sportmonks_service.dart';

void main() {
  runApp(const Formula1App());
}

class Formula1App extends StatelessWidget {
  const Formula1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fórmula 1',
      theme: AppTheme.lightTheme,
      home: RepositoryProvider(
        create: (context) => SportMonksService(),
        child: const HomeScreen(),
      ),
    );
  }
}