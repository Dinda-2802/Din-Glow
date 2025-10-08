import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainTabBar extends StatefulWidget {
  final String username;
  final String category;

  const MainTabBar({super.key, required this.username, required this.category});

  @override
  State<MainTabBar> createState() => _MainTabBarState();
}

class _MainTabBarState extends State<MainTabBar> {
  int _currentIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(
        username: widget.username,
        category: widget.category,
      ),
      ProfileScreen(
        username: widget.username,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color.fromARGB(255, 234, 26, 96),
        unselectedItemColor: const Color.fromARGB(255, 243, 144, 144),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
