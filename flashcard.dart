import 'package:flutter/material.dart';
import 'screens/splash_screen.dart'; // لێرەدا بەستنەوەی سپلاش سکرینەکە کراوە
import 'screens/home_screen.dart';
import 'screens/manage_screen.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const CyberFlashcardApp());
}

class CyberFlashcardApp extends StatelessWidget {
  const CyberFlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cyber Neon Flashcards',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060214), // ڕەشی قووڵی سایبەر
        primaryColor: const Color(0xFF00FFFF), // Cyan نێۆن
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FFFF),
          secondary: Color(0xFFFF007F), // Hot Pink نێۆن
          surface: Color(0xFF13092D), // وەنەوشەیی تاریکی ناو کارتەکان
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0420),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF00FFFF),
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            shadows: [Shadow(color: Color(0xFF00FFFF), blurRadius: 10)],
          ),
          iconTheme: IconThemeData(color: Color(0xFFFF007F)),
        ),
      ),
      // یەکەم شاشە کە ئەپەکە دەکرێتەوە لێرەوە دەستپێدەکات
      home: const SplashScreen(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const ManageScreen(),
    const DashboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFFF007F), width: 0.5)),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF0A0420),
          currentIndex: _currentIndex,
          selectedItemColor: const Color(0xFF00FFFF),
          unselectedItemColor: Colors.grey.shade600,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.style_outlined),
                activeIcon: Icon(Icons.style, color: Color(0xFF00FFFF)),
                label: 'Study'),
            BottomNavigationBarItem(
                icon: Icon(Icons.edit_note_outlined),
                activeIcon: Icon(Icons.edit_note, color: Color(0xFF00FFFF)),
                label: 'Manage'),
            BottomNavigationBarItem(
                icon: Icon(Icons.analytics_outlined),
                activeIcon: Icon(Icons.analytics, color: Color(0xFF00FFFF)),
                label: 'Terminal'),
          ],
        ),
      ),
    );
  }
}
