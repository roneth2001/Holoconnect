import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/utils/validators.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/app_input_field.dart';
import 'package:holoconnect_app/core/widgets/loading_indicator.dart';
import 'package:holoconnect_app/features/auth/controllers/auth_controller.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final AuthController _authController = AuthController();
  final _formKey = GlobalKey<FormState>();

  AuthModel? _user;
  bool isLoading = true;
  bool isUpdating = false;

  // Controllers
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  late TextEditingController facebookController;
  late TextEditingController instagramController;
  late TextEditingController xController;
  late TextEditingController linkedinController;
  late TextEditingController githubController;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() => isLoading = true);
    final doc = await _authController.getUserData();
    _user = AuthModel.fromDocument(doc);

    // Initialize controllers
    nameController = TextEditingController(text: _user!.name);
    phoneController = TextEditingController(text: _user!.phone);
    addressController = TextEditingController(text: _user!.address);
    emailController = TextEditingController(text: _user!.email);
    facebookController = TextEditingController(text: _user!.facebook);
    instagramController = TextEditingController(text: _user!.instagram);
    xController = TextEditingController(text: _user!.twitter);
    linkedinController = TextEditingController(text: _user!.linkedin);
    githubController = TextEditingController(text: _user!.github);

    setState(() => isLoading = false);
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isUpdating = true);

    try {
      await _authController.updateUserProfile(
        uid: _user!.uid,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        email: emailController.text.trim(),
        facebook: facebookController.text.trim(),
        instagram: instagramController.text.trim(),
        twitter: xController.text.trim(),
        linkedin: linkedinController.text.trim(),
        github: githubController.text.trim(),
      );

      Helpers.showSnackBar(context, "Profile updated!", color: AppColors.success);

      // Reload user
      await _loadUser();
    } catch (e) {
      Helpers.showSnackBar(context, "Update failed: $e", color: AppColors.error);
    }

    setState(() => isUpdating = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const LoadingIndicator();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppInputField(
                label: "Full Name",
                controller: nameController,
                validator: Validators.validateName,
              ),
              AppInputField(
                label: "Phone",
                controller: phoneController,
                inputType: TextInputType.phone,
                validator: Validators.validatePhone,
              ),
              AppInputField(
                label: "Address",
                controller: addressController,
              ),
              AppInputField(
                label: "Email",
                controller: emailController,
                inputType: TextInputType.emailAddress,
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: 16),
              const Text(
                "Social Links (Optional)",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primaryDark),
              ),
              const SizedBox(height: 8),
              AppInputField(
                label: "Facebook",
                controller: facebookController,
              ),
              AppInputField(
                label: "Instagram",
                controller: instagramController,
              ),
              AppInputField(
                label: "X (Twitter)",
                controller: xController,
              ),
              AppInputField(
                label: "LinkedIn",
                controller: linkedinController,
              ),
              AppInputField(
                label: "GitHub",
                controller: githubController,
              ),
              const SizedBox(height: 24),
              AppButton(
                text: "Update Profile",
                onPressed: _updateProfile,
                isLoading: isUpdating,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
