import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/core/widgets/glass_container.dart';
import 'package:rondo_mobile/features/auth/auth_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rondo_mobile/features/auth/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final isLoggedIn = authState.isAuthenticated;
    final user = authState.user;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: isLoggedIn ? _buildUserProfile(context, ref, user) : _buildGuestProfile(context),
        ),
      ),
    );
  }

  Widget _buildGuestProfile(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        // Guest Avatar
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24, width: 2),
            color: Colors.white10,
          ),
          child: const Icon(Icons.person_outline, size: 50, color: Colors.white54),
        ),
        const SizedBox(height: 20),
        
        Text(
          'Explorateur',
          style: GoogleFonts.outfit(
            color: AppColors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Connecte-toi pour vivre l\'expérience complète.',
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(color: Colors.white54),
        ),
        const SizedBox(height: 40),

        // Login Button
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AuthScreen()),
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(30),
              boxShadow: AppColors.neonGlow,
            ),
            child: Center(
              child: Text(
                'SE CONNECTER / S\'INSCRIRE',
                style: GoogleFonts.outfit(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),

        // Benefits
        _buildBenefitRow(Icons.camera_alt_outlined, 'Publier des stories'),
        _buildBenefitRow(Icons.favorite_border, 'Sauvegarder tes lieux favoris'),
        _buildBenefitRow(Icons.notifications_none, 'Recevoir les alertes vibes'),
      ],
    );
  }

  Widget _buildBenefitRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 20),
          Text(
            text,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserProfile(BuildContext context, WidgetRef ref, Map<String, dynamic>? user) {
    return Column(
      children: [
        const SizedBox(height: 20),
        // Avatar
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2),
            boxShadow: AppColors.neonGlow,
            image: const DecorationImage(
              image: AssetImage('assets/images/logo.png'),
            ),
          ),
        ),
        const SizedBox(height: 20),
        
        // Username
        Text(
          '@${user?['username'] ?? 'Utilisateur'}',
          style: GoogleFonts.outfit(
            color: AppColors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        
        // Badges
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildBadge('#${user?['role'] == 'pro' ? 'PRO' : 'Explorateur'}'),
            const SizedBox(width: 10),
            _buildBadge('#Chilleur'),
          ],
        ),
        const SizedBox(height: 40),

        // Menu Cards
        _buildMenuCard(Icons.favorite, 'Mes Favoris', '0 lieux'),
        const SizedBox(height: 15),
        _buildMenuCard(Icons.notifications, 'Notifications', 'Aucune nouvelle'),
        const SizedBox(height: 15),
        _buildMenuCard(Icons.settings, 'Paramètres', ''),
        
        const SizedBox(height: 40),
        
        // Pro Button
        if (user?['role'] != 'pro')
          GlassContainer(
            padding: const EdgeInsets.all(20),
            color: AppColors.primary.withOpacity(0.1),
            child: Row(
              children: [
                const Icon(Icons.business, color: AppColors.primary),
                const SizedBox(width: 15),
                Text(
                  'Passer en mode PRO',
                  style: GoogleFonts.outfit(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios, color: AppColors.primary, size: 16),
              ],
            ),
          ),

        const SizedBox(height: 40),
        // Logout
        TextButton(
          onPressed: () {
            ref.read(authProvider.notifier).logout();
          },
          child: Text('Se déconnecter', style: GoogleFonts.outfit(color: Colors.white38)),
        ),
      ],
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
      ),
    );
  }

  Widget _buildMenuCard(IconData icon, String title, String subtitle) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(icon, color: AppColors.white),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 16),
        ],
      ),
    );
  }
}
