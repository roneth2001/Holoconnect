import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/app_input_field.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';
import 'package:holoconnect_app/features/user_profile/controllers/user_controller.dart';

class EditProfessionalAccountScreen extends StatefulWidget {
  final ProfessionalAccountModel professionalAccount;

  const EditProfessionalAccountScreen({super.key, required this.professionalAccount});

  @override
  State<EditProfessionalAccountScreen> createState() => _EditProfessionalAccountScreenState();
}

class _EditProfessionalAccountScreenState extends State<EditProfessionalAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final UserController _userController = UserController();

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  bool isSubmitting = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.professionalAccount.title);
    descriptionController = TextEditingController(text: widget.professionalAccount.description);
  }

  List<String> _generateKeywords(String text) {
    final words = text.toLowerCase().split(' ');
    final keywords = <String>{};

    for (var word in words) {
      for (int i = 1; i <= word.length; i++) {
        keywords.add(word.substring(0, i));
      }
    }

    return keywords.toList();
  }

  Future<void> _updateProfessionalAccount() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSubmitting = true);

    try {
      final updatedTitle = titleController.text.trim();
      final updatedDescription = descriptionController.text.trim();
      final keywords = _generateKeywords('$updatedTitle $updatedDescription');

      final updatedAccount = ProfessionalAccountModel(
        uid: widget.professionalAccount.uid,
        title: updatedTitle,
        name: widget.professionalAccount.name,
        description: updatedDescription,
        keywords: keywords,
      );

      // Update in Firestore
      await _userController.updateProfessionalAccount(updatedAccount);

      Helpers.showSnackBar(context, "Professional account updated!", color: AppColors.success);

      Navigator.pop(context);
    } catch (e) {
      Helpers.showSnackBar(context, "Update failed: $e", color: AppColors.error);
    }

    setState(() => isSubmitting = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Professional Account"),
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
                text: "Update Account",
                onPressed: _updateProfessionalAccount,
                isLoading: isSubmitting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
