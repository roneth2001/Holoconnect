import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/features/auth/controllers/auth_controller.dart';
import 'package:holoconnect_app/home/widget.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = AuthController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("HoloConnect"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header / intro
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome to HoloConnect",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Manage your profile, professional identity,\n"
                  "and discover other professionals easily.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Menu buttons
          Expanded(
            child: ListView(
              children: [
                HomeMenuButton(
                  icon: Icons.person_outline,
                  title: "My Profile",
                  subtitle: "View and edit your personal information",
                  onTap: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
                HomeMenuButton(
                  icon: Icons.badge_outlined,
                  title: "Professional Account",
                  subtitle: "Create or manage your professional profile",
                  onTap: () {
                    Navigator.pushNamed(context, '/createProfessional');
                  },
                ),
                HomeMenuButton(
                  icon: Icons.search,
                  title: "Search Professionals",
                  subtitle: "Find people by title, skills or role",
                  onTap: () {
                    Navigator.pushNamed(context, '/search');
                  },
                ),
                HomeMenuButton(
                  icon: Icons.settings_outlined,
                  title: "Settings",
                  subtitle: "App preferences (coming soon)",
                  onTap: () {
                    // TODO: add settings page later
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Settings coming soon"),
                      ),
                    );
                  },
                ),
                HomeMenuButton(
                  icon: Icons.logout,
                  title: "Logout",
                  subtitle: "Sign out from this device",
                  onTap: () async {
                    await authController.logout();
                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/login',
                        (route) => false,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
