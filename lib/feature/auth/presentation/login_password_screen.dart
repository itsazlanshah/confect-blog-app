import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/presentation/start_profile_screen.dart';
import 'package:confect_app/feature/auth/presentation/verification_code_screen.dart';
import 'package:confect_app/feature/auth/widget/password_input_field.dart';
import 'package:confect_app/feature/auth/widget/auth_submit_button.dart';
import 'package:confect_app/feature/home/presentation/home_screen.dart';

class LoginPasswordScreen extends StatefulWidget {
  const LoginPasswordScreen({super.key, this.emailOrUsername});

  final String? emailOrUsername;

  @override
  State<LoginPasswordScreen> createState() => _LoginPasswordScreenState();
}

class _LoginPasswordScreenState extends State<LoginPasswordScreen> {
  final _passwordController = TextEditingController();
  bool _obscureText = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final password = _passwordController.text.trim();
    if (password.isEmpty || _isLoading) return;

    setState(() => _isLoading = true);
    try {
      final user = await MockAuthRepository.signIn(
        widget.emailOrUsername ?? '',
        password,
      );
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: 'Welcome back, ${user.fullName}!',
        icon: Icons.check_circle_outline_rounded,
      );
      final destination = user.isNewUser
          ? StartProfileScreen(user: user)
          : const HomeScreen();
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute<void>(builder: (_) => destination));
    } on Exception catch (error) {
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: error.toString().replaceFirst('Exception: ', ''),
        icon: Icons.error_outline_rounded,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canContinue = _passwordController.text.trim().isNotEmpty;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const AppBackButton(),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => VerificationCodeScreen(
                            email:
                                widget.emailOrUsername ?? 'admin@confect.com',
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Forget Password?',
                      style: TextStyle(
                        color: Color(0xFF9D62FF),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Welcome To Confect',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF121212),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Enter your password',
                style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 36),
              PasswordInputField(
                controller: _passwordController,
                obscureText: _obscureText,
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _signIn(),
                onVisibilityToggle: () =>
                    setState(() => _obscureText = !_obscureText),
              ),
              const SizedBox(height: 40),
              AuthSubmitButton(
                label: 'Continue',
                isEnabled: canContinue,
                isLoading: _isLoading,
                disabledColor: const Color(0xFFD4C0FB),
                onPressed: _signIn,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
