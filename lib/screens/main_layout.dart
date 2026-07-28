import 'package:flutter/material.dart';
import 'movie_list_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  _MainLayoutState createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 1; // Default to 'Watch'

  final List<Widget> _screens = [
    const Center(child: Text('Dashboard Placeholder')),
    const MovieListScreen(),
    const Center(child: Text('Media Library Placeholder')),
    const Center(child: Text('More Placeholder')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA), // Light grey background
      body: Stack(
        children: [
          _screens[_currentIndex],
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 75,
              padding: const EdgeInsets.only(top: 8),
              decoration: const BoxDecoration(
                color: Color(0xFF2E2739),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(27),
                  topRight: Radius.circular(27),
                ),
              ),
              child: BottomNavigationBar(
                backgroundColor: Colors.transparent,
                type: BottomNavigationBarType.fixed,
                elevation: 0,
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.grey,
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.dashboard_customize_rounded),
                    label: 'Dashboard',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.play_circle_filled_rounded),
                    label: 'Watch',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.folder_copy_rounded),
                    label: 'Media Library',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.format_list_bulleted_rounded),
                    label: 'More',
                  ),
                ],
                selectedFontSize: 10,
                unselectedFontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
