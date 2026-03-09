// 
import 'package:flutter/material.dart';
import 'package:flutterpractice/homescreen.dart';
import 'package:flutterpractice/listviewcolumn.dart';
import 'package:flutterpractice/listviewrow.dart';
import 'package:flutterpractice/profilescreen.dart';

class Bottomiconsbar extends StatefulWidget {
  const Bottomiconsbar({super.key});

  @override
  State<Bottomiconsbar> createState() => _BottomiconsbarState();
}

class _BottomiconsbarState extends State<Bottomiconsbar> {
  int _currentindex = 0;

  // Pages for each icon
  final List<Widget> _pages = [
    HomeScreen(),
    ListViewColumn(),
    ListViewRow(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentindex], // Show selected page
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Important for 4+ icons
        currentIndex: _currentindex,
        onTap: (index) {
          setState(() {
            _currentindex = index;
          });
        },
        selectedItemColor: Colors.blue,    // Active icon color
        unselectedItemColor: Colors.grey,  // Inactive icon color
        backgroundColor: Colors.white,     // Bar background color
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.view_column), label: "Column"),
          BottomNavigationBarItem(
              icon: Icon(Icons.rowing_rounded), label: "Row"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
