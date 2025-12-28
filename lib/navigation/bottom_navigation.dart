import 'package:flutter/material.dart';
import '../dashboard/dashboard_page.dart';
import '../dashboard/room_list_page.dart';
import '../dashboard/stats_page.dart';
import '../features/auth/login_page.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),        // Home
    const RoomListPage(blockName: 'Bloc A'), // Room (par défaut Bloc A)
    const StatsPage(),            // Plus
    const StatsPage(),            // Year (placeholder, à remplacer)
    const LoginPage(),            // Setting (ou profil)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.meeting_room), label: 'Room'),
          BottomNavigationBarItem(
              icon: Icon(Icons.add), label: 'Plus'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Year'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Setting'),
        ],
      ),
    );
  }
}
