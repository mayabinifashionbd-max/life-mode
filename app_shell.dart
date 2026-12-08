import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'noor_screen.dart';
import 'islamic_screen.dart';
import 'focus_screen.dart';
import 'profile_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;
  final pages = const [
    HomeScreen(), NoorScreen(), IslamicScreen(), FocusScreen(), ProfileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'Noor AI'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Islamic'),
          NavigationDestination(icon: Icon(Icons.timer_outlined), label: 'Focus'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
