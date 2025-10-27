import 'package:flutter/material.dart';
import 'package:food/pages/leader_board_page.dart';
import 'package:food/pages/profile_page.dart';
import 'package:food/pages/quiz_category_page.dart';

class NavBarCategorySelectionScreen extends StatefulWidget {
  final int initialIndex;
  const NavBarCategorySelectionScreen({super.key, this.initialIndex = 1});

  @override
  State<NavBarCategorySelectionScreen> createState() =>
      _NavBarCategorySelectionScreenState();
}

class _NavBarCategorySelectionScreenState
    extends State<NavBarCategorySelectionScreen> {
  final PageStorageBucket bucket = PageStorageBucket();
  final pages = [
    const QuizCategoryPage(),
    const LeaderBoardPage(),
    const ProfilePage(),
  ];

  late int _selectedIndex;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageStorage(bucket: bucket, child: pages[_selectedIndex]),
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
