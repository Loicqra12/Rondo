import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/core/widgets/glass_container.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/core/widgets/glass_container.dart';
import 'package:rondo_mobile/features/auth/auth_provider.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _isLogin = true; // Toggle between Login and Sign Up
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                _isLogin ? 'Bon retour !' : 'Rejoins la vibe.',
                style: GoogleFonts.outfit(
                  color: AppColors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _isLogin 
                  ? 'Connecte-toi pour retrouver tes favoris.' 
                  : 'Crée un compte pour publier et interagir.',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),

              // Form Container
              GlassContainer(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Tabs (Email / Phone)
                    Row(
                      children: [
                        Expanded(child: _buildTab('Email', true)),
                        Expanded(child: _buildTab('Téléphone', false)),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Inputs
                    if (!_isLogin) ...[
                      _buildInput(Icons.person_outline, 'Nom d\'utilisateur', controller: _usernameController),
                      const SizedBox(height: 20),
                    ],
                    _buildInput(Icons.email_outlined, 'Email', controller: _emailController),
                    const SizedBox(height: 20),
                    _buildInput(Icons.lock_outline, 'Mot de passe', isPassword: true, controller: _passwordController),
                    
                    const SizedBox(height: 30),

                    // Error Message
                    if (ref.watch(authProvider).error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          ref.watch(authProvider).error!,
                          style: const TextStyle(color: AppColors.error),
                        ),
                      ),

                    // Main Button
                    GestureDetector(
                      onTap: () async {
                        final auth = ref.read(authProvider.notifier);
                        bool success;
                        
                        if (_isLogin) {
                          success = await auth.login(
                            _emailController.text,
                            _passwordController.text,
                          );
                        } else {
                          success = await auth.register(
                            _usernameController.text,
                            _emailController.text,
                            _passwordController.text,
                          );
                        }

                        if (success && mounted) {
                          Navigator.pop(context); // Return to Profile or Home
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: AppColors.neonGlow,
                        ),
                        child: Center(
                          child: ref.watch(authProvider).isLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : Text(
                                  _isLogin ? 'SE CONNECTER' : 'CONTINUER',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              
              // Divider
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.white24)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('OU', style: GoogleFonts.outfit(color: Colors.white54)),
                  ),
                  const Expanded(child: Divider(color: Colors.white24)),
                ],
              ),
              const SizedBox(height: 30),

              // Social Buttons
              _buildSocialButton('assets/images/google_logo.png', 'Continuer avec Google'), // Placeholder icon
              const SizedBox(height: 15),
              _buildSocialButton('assets/images/apple_logo.png', 'Continuer avec Apple'), // Placeholder icon

              const SizedBox(height: 40),

              // Toggle Login/Signup
              Center(
                child: GestureDetector(
                  onTap: () => setState(() => _isLogin = !_isLogin),
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.outfit(color: Colors.white70),
                      children: [
                        TextSpan(text: _isLogin ? 'Pas encore de compte ? ' : 'Déjà un compte ? '),
                        TextSpan(
                          text: _isLogin ? 'Créer un compte' : 'Se connecter',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: GoogleFonts.outfit(
          color: isSelected ? AppColors.white : Colors.white38,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildInput(IconData icon, String hint, {bool isPassword = false, TextEditingController? controller}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: GoogleFonts.outfit(color: Colors.white),
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.white54),
          hintText: hint,
          hintStyle: GoogleFonts.outfit(color: Colors.white38),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSocialButton(String iconPath, String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon(Icons.g_mobiledata, color: Colors.white, size: 24), // Temporary Icon
          Text(
            label,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
