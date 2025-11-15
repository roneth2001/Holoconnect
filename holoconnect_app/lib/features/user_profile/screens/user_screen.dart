import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/loading_indicator.dart';
import 'package:holoconnect_app/features/auth/controllers/auth_controller.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthController _authController = AuthController();
  AuthModel? _user;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() => isLoading = true);
    final doc = await _authController.getUserData();
    setState(() {
      _user = AuthModel.fromDocument(doc);
      isLoading = false;
    });
  }

  void _logout() async {
    await _authController.logout();
    // TODO: Navigate to login screen
    // Helpers.navigateReplace(context, const LoginScreen());
  }

  void _createProfessionalAccount() {
    // TODO: Navigate to create professional account screen
    // Helpers.navigate(context, const CreateProfessionalAccountScreen());
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const LoadingIndicator();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: _user == null
          ? const Center(child: Text('No user data found'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // PERSONAL INFO
                  const Text(
                    "Personal Info",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                  Text("Name: ${_user!.name}"),
                  Text("Phone: ${_user!.phone}"),
                  Text("Address: ${_user!.address}"),
                  Text("Email: ${_user!.email}"),

                  const SizedBox(height: 24),

                  // SOCIAL LINKS
                  const Text(
                    "Social Links",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                  Text("Facebook: ${_user!.facebook.isNotEmpty ? _user!.facebook : 'Not Provided'}"),
                  Text("Instagram: ${_user!.instagram.isNotEmpty ? _user!.instagram : 'Not Provided'}"),
                  Text("X (Twitter): ${_user!.twitter.isNotEmpty ? _user!.twitter : 'Not Provided'}"),
                  Text("LinkedIn: ${_user!.linkedin.isNotEmpty ? _user!.linkedin : 'Not Provided'}"),
                  Text("GitHub: ${_user!.github.isNotEmpty ? _user!.github : 'Not Provided'}"),

                  const SizedBox(height: 24),

                  // PROFESSIONAL ACCOUNT
                  _user!.hasProfessionalAccount
                      ? const Text(
                          "You already have a Professional Account",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryDark),
                        )
                      : AppButton(
                          text: "Create Professional Account",
                          onPressed: _createProfessionalAccount,
                        ),
                ],
              ),
            ),
    );
  }
}
