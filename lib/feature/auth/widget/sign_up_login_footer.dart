import 'package:flutter/material.dart';

class SignUpLoginFooter extends StatelessWidget {
  const SignUpLoginFooter({super.key, required this.onLogin});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Already have an account? ',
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
        ),
      ),
    );
  }
}
