import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/domain/user_model.dart';
import 'package:confect_app/feature/auth/widget/start_profile_form.dart';
import 'package:confect_app/feature/subscription/presentation/subscription_screen.dart';

class StartProfileScreen extends StatefulWidget {
  const StartProfileScreen({super.key, this.user});

  final UserModel? user;

  @override
  State<StartProfileScreen> createState() => _StartProfileScreenState();
}

class _StartProfileScreenState extends State<StartProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user?.fullName ?? '');
    final username = widget.user?.username ?? '';
    _usernameController = TextEditingController(
      text: username.isEmpty || username.startsWith('@')
          ? username
          : '@$username',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_isLoading ||
        _nameController.text.trim().isEmpty ||
        _usernameController.text.trim().isEmpty) {
      return;
    }
    setState(() => _isLoading = true);
    try {
      await MockAuthRepository.updateProfile(
        name: _nameController.text,
        username: _usernameController.text,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const SubscriptionScreen()),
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
                'Start Your Profile',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'This is how you’re displayed in community',
                style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 40),
              StartProfileForm(
                nameController: _nameController,
                usernameController: _usernameController,
                isLoading: _isLoading,
                onChanged: () => setState(() {}),
                onContinue: _continue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
