import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Din-Glow App',
      theme: ThemeData(primarySwatch: Colors.pink),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => SplashScreen(toggleTheme: () {}),
        '/home': (context) =>
            HomeScreen(username: "Dinda", category: "General"),
        '/category': (context) => CategoryScreen(username: "Dinda"),
        '/profile': (context) =>
            const ProfileScreen(username: "Dinda"), // sesuaikan nanti
      },
    );
  }
}
