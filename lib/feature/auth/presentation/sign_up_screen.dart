import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/presentation/login_email_screen.dart';
import 'package:confect_app/feature/auth/widget/sign_up_form.dart';
import 'package:confect_app/feature/auth/widget/sign_up_login_footer.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final validEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    final validUsername =
        username.isNotEmpty && !username.contains(RegExp(r'\s'));
    return name.isNotEmpty &&
        validEmail &&
        validUsername &&
        password.length >= 6;
  }

  void _openLogin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const LoginEmailScreen()));
  }

  Future<void> _createAccount() async {
    if (!_isFormValid || _isLoading) return;
    setState(() => _isLoading = true);
    try {
      await MockAuthRepository.signUp(
        fullName: _nameController.text,
        email: _emailController.text,
        username: _usernameController.text,
        password: _passwordController.text,
      );
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: 'Account created! Please log in.',
        icon: Icons.check_circle_outline_rounded,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const LoginEmailScreen()),
      );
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
    final formValid = _isFormValid;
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
                'Join Confect',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Enter your details to create an account',
                style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 28),
              SignUpForm(
                nameController: _nameController,
                identifierController: _emailController,
                usernameController: _usernameController,
                passwordController: _passwordController,
                obscurePassword: _obscurePassword,
                isLoading: _isLoading,
                isValid: formValid,
                onChanged: () => setState(() {}),
                onPasswordVisibilityToggle: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onSubmit: _createAccount,
              ),
              const Spacer(),
              SignUpLoginFooter(onLogin: _openLogin),
            ],
          ),
        ),
      ),
    );
  }
}
