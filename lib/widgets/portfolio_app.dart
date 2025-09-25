import 'package:flutter/material.dart';
import '../widgets/navigation_drawer.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/full_profile_screen.dart';
import '../screens/projects_screen.dart';
import '../screens/contact_screen.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  String _currentScreen = 'home';
  bool _showMenu = false;

  void _toggleMenu() {
    setState(() {
      _showMenu = !_showMenu;
    });
  }

  void _navigateToScreen(String screen) {
    setState(() {
      _currentScreen = screen;
      _showMenu = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: Color(0xFFE5E7EB),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF374151),
                        ),
                      ),
                      IconButton(
                        onPressed: _toggleMenu,
                        icon: const Icon(
                          Icons.menu,
                          size: 24,
                          color: Color(0xFF374151),
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          padding: const EdgeInsets.all(8),
                        ),
                      ),
                    ],
                  ),
                ),

                // Screen Content
                _buildCurrentScreen(),
              ],
            ),

            // Navigation Drawer Overlay
            if (_showMenu)
              CustomNavigationDrawer(
                onNavigate: _navigateToScreen,
                onClose: _toggleMenu,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentScreen) {
      case 'home':
        return HomeScreen(onNavigate: _navigateToScreen);
      case 'profile':
        return ProfileScreen(onNavigate: _navigateToScreen);
      case 'fullProfile':
        return FullProfileScreen(onNavigate: _navigateToScreen);
      case 'projects':
        return const ProjectsScreen();
      case 'contact':
        return const ContactScreen();
      default:
        return HomeScreen(onNavigate: _navigateToScreen);
    }
  }
}
