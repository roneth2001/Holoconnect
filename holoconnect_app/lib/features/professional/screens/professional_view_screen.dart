import 'package:flutter/material.dart';
import 'package:holoconnect_app/core/constants/colors.dart';
import 'package:holoconnect_app/core/utils/helpers.dart';
import 'package:holoconnect_app/core/widgets/app_button.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';

class ProfessionalViewScreen extends StatelessWidget {
  final AuthModel user;
  final ProfessionalAccountModel professional;

  final bool isOwner;
  

  const ProfessionalViewScreen({
    super.key,
    required this.user,
    required this.professional,
    required this.isOwner,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(professional.title),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              professional.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),

            // Name (visible always)
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Divider(height: 30),

            // Description
            const Text(
              "About",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              professional.description,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),

            const SizedBox(height: 24),
            const Divider(),

            // Social Links
            const Text(
              "Social Links",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 10),

            _buildSocialLink("Facebook", user.facebook),
            _buildSocialLink("Instagram", user.instagram),
            _buildSocialLink("X (Twitter)", user.twitter),
            _buildSocialLink("LinkedIn", user.linkedin),
            _buildSocialLink("GitHub", user.github),

            const SizedBox(height: 24),
            const Divider(),

            // Phone & Address only visible if owner
            if (isOwner) ...[
              const SizedBox(height: 10),
              const Text(
                "Personal Details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 10),
              _buildInfoRow("Phone", user.phone),
              _buildInfoRow("Email", user.email),
              _buildInfoRow("Address", user.address),
            ],

            const SizedBox(height: 30),

            if (isOwner)
              AppButton(
                text: "Edit Professional Account",
                onPressed: () {
                  Navigator.pushNamed(context, "/editProfessional", arguments: professional);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLink(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();

    return InkWell(
      onTap: () => Helpers.openURL(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            const Icon(Icons.link, size: 18, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "$label: $value",
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.primaryDark,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
