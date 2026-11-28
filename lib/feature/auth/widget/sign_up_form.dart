import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_text_field.dart';
import 'package:confect_app/feature/auth/widget/password_input_field.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required this.nameController,
    required this.identifierController,
    required this.usernameController,
    required this.passwordController,
    required this.obscurePassword,
    required this.isLoading,
    required this.isValid,
    required this.onChanged,
    required this.onPasswordVisibilityToggle,
    required this.onSubmit,
  });

  final TextEditingController nameController;
  final TextEditingController identifierController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final bool isLoading;
  final bool isValid;
  final VoidCallback onChanged;
  final VoidCallback onPasswordVisibilityToggle;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          controller: nameController,
          hintText: 'Full Name',
          textInputAction: TextInputAction.next,
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 20),
        AppTextField(
          controller: identifierController,
          hintText: 'Email',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 20),
        AppTextField(
          controller: usernameController,
          hintText: 'Username (e.g. adom007)',
          textInputAction: TextInputAction.next,
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 20),
        PasswordInputField(
          controller: passwordController,
          obscureText: obscurePassword,
          hintText: 'Password',
          onChanged: (_) => onChanged(),
          onSubmitted: (_) => onSubmit(),
          onVisibilityToggle: onPasswordVisibilityToggle,
        ),
        const SizedBox(height: 36),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: isValid && !isLoading ? onSubmit : null,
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
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    'Create Account',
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
