import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/presentation/login_password_screen.dart';
import 'package:confect_app/feature/auth/widget/auth_submit_button.dart';

class LoginEmailScreen extends StatefulWidget {
  const LoginEmailScreen({super.key});

  @override
  State<LoginEmailScreen> createState() => _LoginEmailScreenState();
}

class _LoginEmailScreenState extends State<LoginEmailScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _canContinue = false;
  bool _isChecking = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final isValid = _controller.text.trim().isNotEmpty;
    if (isValid != _canContinue) {
      setState(() => _canContinue = isValid);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleContinue() async {
    final identifier = _controller.text.trim();
    if (identifier.isEmpty || _isChecking) return;
    setState(() => _isChecking = true);
    final exists = await MockAuthRepository.checkEmailExists(identifier);
    if (!mounted) return;
    setState(() => _isChecking = false);
    if (!exists) {
      AppFloatingNotification.show(
        context,
        message: 'No account found with this email. Please sign up.',
        icon: Icons.error_outline_rounded,
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LoginPasswordScreen(emailOrUsername: identifier),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const AppBackButton(),
              const SizedBox(height: 32),
              const Text(
                'Welcome To Confect',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Enter your username or email address',
                style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 36),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _handleContinue(),
                autofocus: true,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF1E293B),
                  fontWeight: FontWeight.w500,
                ),
                decoration: const InputDecoration(
                  hintText: 'Username or Email',
                  hintStyle: TextStyle(color: Color(0xFFCBD5E1), fontSize: 15),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFFE2E8F0),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFBAE6FD), width: 2),
                  ),
                  contentPadding: EdgeInsets.only(bottom: 8),
                ),
              ),
              const SizedBox(height: 40),
              AuthSubmitButton(
                label: 'Continue',
                isEnabled: _canContinue,
                isLoading: _isChecking,
                onPressed: _handleContinue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
