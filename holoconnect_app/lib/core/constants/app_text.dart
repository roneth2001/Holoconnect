import 'package:flutter/material.dart';
import 'colors.dart';

class AppText {
  // App Name
  static const String appName = "Holo Connect";
  static const String appTagline = "Connecting Realities Seamlessly";
  static const String welcomeMessage = "Welcome to Holo Connect";
  static const String loginTxt = "Log in to continue";
  static const String loginSubtitle = "Please enter your credentials";
  static const String signupTxt = "Create a new account";
  static const String signupSubtitle = "Join us and explore the metaverse";
  static const String forgotPasswordTxt = "Forgot Password?";
  // -------------------------
  // HEADINGS (H1 – H4)
  // -------------------------

  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  // -------------------------
  // BODY TEXT
  // -------------------------

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.textSecondary,
  );

  static const TextStyle bodyBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle small = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const TextStyle smallBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // -------------------------
  // BUTTON TEXT
  // -------------------------

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // -------------------------
  // LABELS & HINTS
  // -------------------------

  static const TextStyle label = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle hint = TextStyle(
    fontSize: 14,
    color: AppColors.textLight,
  );


}
