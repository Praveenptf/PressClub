// Main Dashboard
import 'package:flutter/material.dart';
import 'package:press_club/Colors/AppTheme.dart';
import 'package:press_club/Models/models.dart';
import 'package:press_club/Screens/AdminDashboard.dart';
import 'package:press_club/Screens/BookingScreen.dart';
import 'package:press_club/Screens/EventScreen.dart';
import 'package:press_club/Screens/HomeScreen.dart';
import 'package:press_club/Screens/ProfileScreen.dart';

class MainDashboard extends StatefulWidget {
  final User user;

  MainDashboard({required this.user});

  @override
  _MainDashboardState createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _currentIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeScreen(user: widget.user),
      EventsScreen(user: widget.user),
      if (widget.user.role == UserRole.brand && widget.user.isApproved)
        BookingsScreen(user: widget.user),
      if (widget.user.role == UserRole.admin) AdminDashboard(user: widget.user),
      ProfileScreen(user: widget.user),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: Colors.grey,
          items: _getBottomNavItems(),
        ),
      ),
    );
  }

  List<BottomNavigationBarItem> _getBottomNavItems() {
    List<BottomNavigationBarItem> items = [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
    ];

    if (widget.user.role == UserRole.brand && widget.user.isApproved) {
      items.add(
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Bookings'));
    }

    if (widget.user.role == UserRole.admin) {
      items.add(BottomNavigationBarItem(
          icon: Icon(Icons.admin_panel_settings), label: 'Admin'));
    }

    items.add(
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'));

    return items;
  }
}
