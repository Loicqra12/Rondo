import 'package:flutter/material.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/core/widgets/glass_container.dart';

class GlassBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const GlassBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: GlassContainer(
        height: 70,
        borderRadius: 35,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(0, Icons.search, 'Recherche'),
            
            // Central Add Button
            GestureDetector(
              onTap: () => onTap(1), // Index for Add Action
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: AppColors.neonGlow,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),

            _buildNavItem(2, Icons.map, 'Map', isMain: true),
            _buildNavItem(3, Icons.person_outline, 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label, {bool isMain = false}) {
    final isSelected = currentIndex == index;
    final color = isSelected ? AppColors.primary : Colors.white.withOpacity(0.5);

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
        ],
      ),
    );
  }
}
