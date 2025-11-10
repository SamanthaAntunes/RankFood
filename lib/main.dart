import 'package:flutter/material.dart';
import 'package:rank/Slash_screen.dart';

void main() {
  runApp(FoodRankApp());
}

class FoodRankApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodRank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF4B0E0E),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color(0xFFD98A29),
        ),
        scaffoldBackgroundColor: Color(0xFF4B0E0E),
      ),
      home: SplashScreen(),
    );
  }
}
