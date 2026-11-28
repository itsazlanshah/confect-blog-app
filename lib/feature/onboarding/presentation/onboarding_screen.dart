import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/confect_logo.dart';
import 'package:confect_app/core/widgets/social_auth_button.dart';
import 'package:confect_app/feature/auth/presentation/login_email_screen.dart';
import 'package:confect_app/feature/auth/presentation/sign_up_screen.dart';
import 'package:confect_app/feature/onboarding/widget/onboarding_auth_links.dart';
import 'package:confect_app/feature/onboarding/widget/onboarding_legal_footer.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void openSignUp() {
      Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const SignUpScreen()));
    }

    void openLogin() {
      Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const LoginEmailScreen()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Color(0xFF9D62FF),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const ConfectLogo(
                  size: 32,
                  strokeWidth: 5.5,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 36),
              const Text(
                'We Are Preparing\nSomething Great\nFor You!',
                style: TextStyle(
                  fontSize: 30,
                  height: 1.25,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF111827),
                  letterSpacing: -0.5,
                ),
              ),
              const Spacer(),
              SocialAuthButton(
                type: SocialButtonType.apple,
                onPressed: openSignUp,
              ),
              const SizedBox(height: 14),
              SocialAuthButton(
                type: SocialButtonType.google,
                onPressed: openSignUp,
              ),
              const SizedBox(height: 14),
              SocialAuthButton(
                type: SocialButtonType.email,
                onPressed: openSignUp,
              ),
              const SizedBox(height: 20),
              Center(child: OnboardingAuthLinks(onLogin: openLogin)),
              const Spacer(),
              const OnboardingLegalFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
