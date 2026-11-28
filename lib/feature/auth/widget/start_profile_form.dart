import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_text_field.dart';
import 'package:confect_app/feature/auth/widget/avatar_upload_widget.dart';

class StartProfileForm extends StatelessWidget {
  const StartProfileForm({
    super.key,
    required this.nameController,
    required this.usernameController,
    required this.isLoading,
    required this.onChanged,
    required this.onContinue,
  });

  final TextEditingController nameController;
  final TextEditingController usernameController;
  final bool isLoading;
  final VoidCallback onChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AvatarUploadWidget(),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                children: [
                  AppTextField(
                    controller: nameController,
                    hintText: 'Full Name',
                    onChanged: (_) => onChanged(),
                  ),
                  const SizedBox(height: 20),
                  AppTextField(
                    controller: usernameController,
                    hintText: 'Username',
                    onChanged: (_) => onChanged(),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 48),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: isLoading ? null : onContinue,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9D62FF),
              disabledBackgroundColor: const Color(0xFFD5BEFB),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    'Continue',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
          ),
        ),
      ],
    );
  }
}
