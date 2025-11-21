import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/app_text.dart' show AppText;
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/constants/sizes.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/utils/validators.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/core/widgets/app_input_field.dart';
import 'package:holoconnect_app/home/screen.dart';
import 'package:holoconnect_app/services/firebase_auth_service.dart';

// Import your AuthService (when ready)
// import '../../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      // TODO: integrate Firebase Auth
      await FirebaseAuthService.instance.signInWithEmailAndPassword(email: emailController.text, password: passwordController.text);

      Helpers.showSnackBar(context, "Login successful!", color: AppColors.success);

      // TODO: Navigate to home screen
      Helpers.navigateReplace(context, const HomeScreen());

    } catch (e) {
      Helpers.showSnackBar(context, "Login failed: $e", color: AppColors.error);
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
              // Title
              Text(
                AppText.loginTxt,
                style: const TextStyle(
                  fontSize: AppSizes.fontXXLarge,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSizes.spaceS),

              // Subtitle
              Text(
                AppText.loginSubtitle,
                style: const TextStyle(
                  fontSize: AppSizes.fontMedium,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppSizes.spaceXL),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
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

                    const SizedBox(height: AppSizes.spaceM),

                    AppButton(
                      text: "Login",
                      onPressed: _login,
                      isLoading: isLoading,
                    ),

                    const SizedBox(height: AppSizes.spaceL),

                    // Go to register
                    GestureDetector(
                      onTap: () {
                        // TODO: Go to signup screen
                        // Helpers.navigate(context, const SignupScreen());
                      },
                      child: Center(
                        child: Text(
                          "Don't have an account? Sign Up",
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
