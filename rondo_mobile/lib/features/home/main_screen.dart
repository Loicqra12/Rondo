import 'package:flutter/material.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/core/widgets/glass_bottom_nav.dart';
import 'package:rondo_mobile/features/map/vibe_map_screen.dart';
import 'package:rondo_mobile/features/profile/profile_screen.dart';
import 'package:rondo_mobile/features/search/search_screen.dart';
import 'package:rondo_mobile/features/story/upload_story_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 2; // Start on Map (Index 2 now)

  final List<Widget> _screens = [
    const SearchScreen(),
    const SizedBox(), // Placeholder for Add Button (handled separately)
    const VibeMapScreen(),
    const ProfileScreen(),
  ];

  void _onNavTap(int index) {
    if (index == 1) {
      // Open Upload Story Screen
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const UploadStoryScreen()),
      );
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          // Main Content
          _screens[_currentIndex],

          // Glass Bottom Nav
          GlassBottomNav(
            currentIndex: _currentIndex,
            onTap: _onNavTap,
          ),
        ],
      ),
    );
  }
}
