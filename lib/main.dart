import 'package:flutter/material.dart';
import 'package:socialmediafeeds/homeScreen.dart';
import 'package:socialmediafeeds/splashscreen.dart';
import 'package:socialmediafeeds/splashscreen.dart';

void main() {
  runApp(const SocialFeed());
}

class SocialFeed extends StatelessWidget {
  const SocialFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // start with SplashScreen
    );
  }
}
