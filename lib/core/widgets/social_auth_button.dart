import 'package:flutter/material.dart';

enum SocialButtonType { apple, google, email }

class SocialAuthButton extends StatelessWidget {
  final SocialButtonType type;
  final VoidCallback onPressed;

  const SocialAuthButton({
    super.key,
    required this.type,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Widget icon;
    String brandText;

    switch (type) {
      case SocialButtonType.apple:
        backgroundColor = Colors.black;
        icon = const Icon(Icons.apple, color: Colors.white, size: 24);
        brandText = 'Apple';
        break;
      case SocialButtonType.google:
        backgroundColor = const Color(0xFF1D4872);
        icon = _buildGoogleIcon();
        brandText = 'Google';
        break;
      case SocialButtonType.email:
        backgroundColor = const Color(0xFFE13F36);
        icon = const Icon(Icons.email_outlined, color: Colors.white, size: 22);
        brandText = 'Email';
        break;
    }

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(alignment: Alignment.centerLeft, child: icon),
            RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
                children: [
                  const TextSpan(
                    text: 'Continue with ',
                    style: TextStyle(fontWeight: FontWeight.w400),
                  ),
                  TextSpan(
                    text: brandText,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoogleIcon() {
    return Container(
      width: 22,
      height: 22,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const Text(
        'G',
        style: TextStyle(
          color: Color(0xFF4285F4),
          fontWeight: FontWeight.w900,
          fontSize: 14,
          height: 1.1,
        ),
      ),
    );
  }
}
