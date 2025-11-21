import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/app_input_field.dart';
import 'package:holoconnect_app/core/widgets/loading_indicator.dart';
import 'package:holoconnect_app/features/auth/controllers/auth_controller.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';
import 'package:holoconnect_app/features/user_profile/controllers/user_controller.dart';

class CreateProfessionalAccountScreen extends StatefulWidget {
  const CreateProfessionalAccountScreen({super.key});

  @override
  State<CreateProfessionalAccountScreen> createState() => _CreateProfessionalAccountScreenState();
}

class _CreateProfessionalAccountScreenState extends State<CreateProfessionalAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthController _authController = AuthController();
  final UserController _userController = UserController();

  bool isLoading = true;
  bool isSubmitting = false;
  AuthModel? _user;

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() => isLoading = true);
    final doc = await _authController.getUserData();
    _user = AuthModel.fromDocument(doc);
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    setState(() => isLoading = false);
  }

  List<String> _generateKeywords(String text) {
    final words = text.toLowerCase().split(' ');
    final keywords = <String>{};

    // Add each word as a keyword
    for (var word in words) {
      for (int i = 1; i <= word.length; i++) {
        keywords.add(word.substring(0, i));
      }
    }
    return keywords.toList();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _user == null) return;

    setState(() => isSubmitting = true);

    try {
      final title = titleController.text.trim();
      final description = descriptionController.text.trim();
      final keywords = _generateKeywords('$title $description');

      // Create professional account object
      final professionalAccount = ProfessionalAccountModel(
        uid: _user!.uid,
        name: _user!.name,
        title: title,
        description: description,
        keywords: keywords,
      );

      // Save to Firestore
      await _userController.createProfessionalAccount(professionalAccount);

      // Update user hasProfessionalAccount flag
      await _userController.updateHasProfessionalAccount(_user!.uid);

      Helpers.showSnackBar(context, "Professional account created!", color: AppColors.success);

      // Navigate back or to profile screen
      Navigator.pop(context);
    } catch (e) {
      Helpers.showSnackBar(context, "Error: $e", color: AppColors.error);
    }

    setState(() => isSubmitting = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const LoadingIndicator();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Professional Account"),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppInputField(
                label: "Title",
                controller: titleController,
                validator: (val) => val == null || val.isEmpty ? "Title is required" : null,
              ),
              AppInputField(
                label: "Description",
                controller: descriptionController,
                validator: (val) => val == null || val.isEmpty ? "Description is required" : null,
              ),
              const SizedBox(height: 24),
              AppButton(
                text: "Create Account",
                onPressed: _submit,
                isLoading: isSubmitting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
