import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/app_text.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/constants/sizes.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/utils/validators.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/app_input_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Social Links
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController xController = TextEditingController();
  final TextEditingController linkedinController = TextEditingController();
  final TextEditingController githubController = TextEditingController();

  bool isLoading = false;

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      // TODO: Firebase Sign Up Logic
      // await AuthService.signUp(
      //   email: emailController.text,
      //   password: passwordController.text,
      //   name: nameController.text,
      //   phone: phoneController.text,
      //   address: addressController.text,
      //   links: {
      //     "facebook": facebookController.text,
      //     "instagram": instagramController.text,
      //     "x": xController.text,
      //     "linkedin": linkedinController.text,
      //     "github": githubController.text,
      //   },
      // );

      Helpers.showSnackBar(context, "Account created!", color: AppColors.success);
      // Helpers.navigateReplace(context, const LoginScreen());

    } catch (e) {
      Helpers.showSnackBar(context, "Signup failed: $e", color: AppColors.error);
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppText.signupTxt,
                style: const TextStyle(
                  fontSize: AppSizes.fontXXLarge,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSizes.spaceS),

              Text(
                AppText.signupSubtitle,
                style: const TextStyle(
                  fontSize: AppSizes.fontMedium,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppSizes.spaceXL),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppInputField(
                      label: "Full Name",
                      hint: "Enter your name",
                      controller: nameController,
                      validator: Validators.validateName,
                    ),

                    AppInputField(
                      label: "Phone Number",
                      hint: "07XXXXXXXX",
                      controller: phoneController,
                      inputType: TextInputType.phone,
                      validator: Validators.validatePhone,
                    ),

                    AppInputField(
                      label: "Address",
                      hint: "Enter your address",
                      controller: addressController,
                    ),

                    AppInputField(
                      label: "Email",
                      hint: "Enter your email",
                      controller: emailController,
                      inputType: TextInputType.emailAddress,
                      validator: Validators.validateEmail,
                    ),

                    AppInputField(
                      label: "Password",
                      hint: "Enter your password",
                      controller: passwordController,
                      isPassword: true,
                      validator: Validators.validatePassword,
                    ),

                    const SizedBox(height: AppSizes.spaceL),

                    // SOCIAL LINKS TITLE
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Social Links (Optional)",
                        style: const TextStyle(
                          fontSize: AppSizes.fontLarge,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.spaceS),

                    AppInputField(
                      label: "Facebook Link",
                      hint: "https://facebook.com/yourprofile",
                      controller: facebookController,
                    ),

                    AppInputField(
                      label: "Instagram Link",
                      hint: "https://instagram.com/yourprofile",
                      controller: instagramController,
                    ),

                    AppInputField(
                      label: "X (Twitter) Link",
                      hint: "https://x.com/yourprofile",
                      controller: xController,
                    ),

                    AppInputField(
                      label: "LinkedIn Link",
                      hint: "https://linkedin.com/in/yourprofile",
                      controller: linkedinController,
                    ),

                    AppInputField(
                      label: "GitHub Link",
                      hint: "https://github.com/yourusername",
                      controller: githubController,
                    ),

                    const SizedBox(height: AppSizes.spaceM),

                    AppButton(
                      text: "Create Account",
                      onPressed: _signup,
                      isLoading: isLoading,
                    ),

                    const SizedBox(height: AppSizes.spaceL),

                    GestureDetector(
                      onTap: () {
                        // Helpers.navigate(context, const LoginScreen());
                      },
                      child: Center(
                        child: Text(
                          "Already have an account? Login",
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
