import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/screens/community_screen.dart'; // Sesuaikan path
import 'package:gunadarma_hackathon/screens/home_screen.dart';
import 'package:gunadarma_hackathon/screens/marketplace_screen.dart';
import 'package:gunadarma_hackathon/screens/profile_screen.dart';
import 'package:gunadarma_hackathon/screens/scan_flow_screen.dart';
import 'package:gunadarma_hackathon/models/upcycling_idea.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _currentIndex = 0;
  final List<UpcyclingIdea> _savedIdeas = [];

  void _saveIdea(UpcyclingIdea idea) {
    if (!_savedIdeas.any((saved) => saved.id == idea.id)) {
      setState(() {
        _savedIdeas.add(idea);
      });
      // Tampilkan notifikasi bahwa ide telah disimpan
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${idea.title} has been saved!'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _navigateToScan() {
    setState(() {
      _currentIndex = 2; // Index untuk halaman Scan
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeScreen(),
      const MarketplaceScreen(),
      ScanFlowScreen(onSaveIdea: _saveIdea),
      CommunityScreen(),
      ProfileScreen(savedIdeas: _savedIdeas),
    ];

    return Scaffold(
      body: SafeArea(
        child: screens[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Theme.of(context).brightness == Brightness.dark ? Colors.green[400] : Colors.green[600],
        unselectedItemColor: Theme.of(context).brightness == Brightness.dark ? Colors.grey[400] : Colors.grey[500],
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}