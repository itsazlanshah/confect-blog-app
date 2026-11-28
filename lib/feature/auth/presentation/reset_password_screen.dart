import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/widget/reset_password_form.dart';
import 'package:confect_app/feature/home/presentation/home_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, this.email = 'admin@confect.com'});

  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmation = true;
  bool _isLoading = false;

  bool get _isValid {
    final password = _passwordController.text;
    return password.length >= 6 &&
        _confirmPasswordController.text.length >= 6 &&
        password == _confirmPasswordController.text;
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (_isLoading) return;
    if (_passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      AppFloatingNotification.show(
        context,
        message: 'Enter and confirm your new password',
        icon: Icons.error_outline_rounded,
      );
      return;
    }
    if (_passwordController.text.length < 6) {
      AppFloatingNotification.show(
        context,
        message: 'Password must be at least 6 characters',
        icon: Icons.error_outline_rounded,
      );
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      AppFloatingNotification.show(
        context,
        message: 'Passwords do not match',
        icon: Icons.error_outline_rounded,
      );
      return;
    }
    setState(() => _isLoading = true);
    try {
      await MockAuthRepository.resetPassword(
        email: widget.email,
        newPassword: _passwordController.text,
      );
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: 'Password updated successfully!',
        icon: Icons.check_circle_outline_rounded,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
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
                'Reset Password',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171725),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Enter your new password',
                style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
              ),
              const SizedBox(height: 36),
              ResetPasswordForm(
                passwordController: _passwordController,
                confirmPasswordController: _confirmPasswordController,
                obscurePassword: _obscurePassword,
                obscureConfirmation: _obscureConfirmation,
                isLoading: _isLoading,
                isValid: _isValid,
                onChanged: () => setState(() {}),
                onTogglePassword: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onToggleConfirmation: () => setState(
                  () => _obscureConfirmation = !_obscureConfirmation,
                ),
                onSubmit: _resetPassword,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
