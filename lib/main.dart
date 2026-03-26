import 'package:flutter/material.dart';
import 'package:runway/views/category_screen.dart';
import 'package:runway/views/splash_screen.dart';

void main() {
  runApp(const RunWay());
}

class RunWay extends StatelessWidget {
  const RunWay({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {CategoryScreen.id: (context) => CategoryScreen()},
      home: SplashScreen(),
    );
  }
}
