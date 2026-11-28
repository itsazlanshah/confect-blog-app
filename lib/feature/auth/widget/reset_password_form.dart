import 'package:flutter/material.dart';
import 'package:confect_app/feature/auth/widget/password_input_field.dart';

class ResetPasswordForm extends StatelessWidget {
  const ResetPasswordForm({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmation,
    required this.isLoading,
    required this.isValid,
    required this.onChanged,
    required this.onTogglePassword,
    required this.onToggleConfirmation,
    required this.onSubmit,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmation;
  final bool isLoading;
  final bool isValid;
  final VoidCallback onChanged;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmation;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PasswordInputField(
          controller: passwordController,
          obscureText: obscurePassword,
          hintText: 'New Password',
          onChanged: (_) => onChanged(),
          onSubmitted: (_) => onChanged(),
          onVisibilityToggle: onTogglePassword,
        ),
        const SizedBox(height: 24),
        PasswordInputField(
          controller: confirmPasswordController,
          obscureText: obscureConfirmation,
          hintText: 'Confirm Password',
          autofocus: false,
          onChanged: (_) => onChanged(),
          onSubmitted: (_) => onSubmit(),
          onVisibilityToggle: onToggleConfirmation,
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: isValid && !isLoading ? onSubmit : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9D62FF),
              disabledBackgroundColor: const Color(0xFFD6C5FC),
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
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
