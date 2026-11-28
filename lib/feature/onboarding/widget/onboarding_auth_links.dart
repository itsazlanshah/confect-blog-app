import 'package:flutter/material.dart';

class OnboardingAuthLinks extends StatelessWidget {
  const OnboardingAuthLinks({super.key, required this.onLogin});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const Text(
          'Already have account? ',
          style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
        ),
        InkWell(
          onTap: onLogin,
          child: const Text(
            'Log In',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF9D62FF),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
