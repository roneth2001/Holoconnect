import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Helpers {
  // SnackBar message
  static void showSnackBar(BuildContext context, String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? Colors.black87,
      ),
    );
  }

  // Navigate to page
  static void navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // Navigate and remove routes
  static void navigateReplace(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // Simple UID generator for local operations (not Firebase)
  static String generateLocalId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  // Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static Future<void> openURL(String value) async {
    if (value.isEmpty) return;

    // Ensure URL has proper scheme
    if (!value.startsWith("http") &&
        !value.startsWith("https") &&
        !value.startsWith("mailto:") &&
        !value.startsWith("tel:")) {
      value = "https://$value";
    }

    final uri = Uri.parse(value);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch $value";
    }
  }
}
