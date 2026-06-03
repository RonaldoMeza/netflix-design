import 'package:flutter/material.dart';
import 'package:netflix_design/core/theme/app_theme.dart';
import 'package:netflix_design/presentation/pages/home_page.dart';

void main() {
  runApp(const NetflixApp());
}

class NetflixApp extends StatelessWidget {
  const NetflixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix Landing Page',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}
