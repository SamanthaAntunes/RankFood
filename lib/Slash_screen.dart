import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4B0E0E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, color: Color(0xFFD98A29), size: 80),
            SizedBox(height: 20),
            Text(
              'FoodRank',
              style: TextStyle(
                color: Color(0xFFD98A29),
                fontSize: 36,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cursive',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
