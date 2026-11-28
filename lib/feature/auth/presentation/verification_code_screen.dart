import 'dart:async';

import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/auth/presentation/reset_password_screen.dart';
import 'package:confect_app/feature/auth/widget/verification_code_content.dart';

class VerificationCodeScreen extends StatefulWidget {
  const VerificationCodeScreen({
    super.key,
    this.email = 'hellobesnik@gmail.com',
  });

  final String email;

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  static const _digitCount = 4;
  final _controllers = List.generate(
    _digitCount,
    (_) => TextEditingController(),
  );
  final _focusNodes = List.generate(_digitCount, (_) => FocusNode());
  Timer? _resendTimer;
  int _secondsRemaining = 30;
  bool _isResending = false;

  bool get _isCodeComplete =>
      _controllers.every((controller) => controller.text.isNotEmpty);

  @override
  void initState() {
    super.initState();
    _runCountdown();
  }

  void _runCountdown() {
    _resendTimer?.cancel();
    _secondsRemaining = 30;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _onDigitChanged(int index, String value) {
    setState(() {});
    if (value.isNotEmpty && index < _digitCount - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  Future<void> _resendCode() async {
    if (_isResending || _secondsRemaining > 0) return;
    setState(() => _isResending = true);
    try {
      await MockAuthRepository.sendOtp(widget.email);
      if (!mounted) return;
      setState(_runCountdown);
      AppFloatingNotification.show(
        context,
        message: 'New verification code sent',
        icon: Icons.mark_email_read_outlined,
      );
    } on Exception catch (error) {
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: error.toString().replaceFirst('Exception: ', ''),
        icon: Icons.error_outline_rounded,
      );
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  void _continue() {
    if (!_isCodeComplete) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ResetPasswordScreen(email: widget.email),
      ),
    );
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: VerificationCodeContent(
          email: widget.email,
          controllers: _controllers,
          focusNodes: _focusNodes,
          secondsRemaining: _secondsRemaining,
          isResending: _isResending,
          isCodeComplete: _isCodeComplete,
          onDigitChanged: (index) =>
              _onDigitChanged(index, _controllers[index].text),
          onFocusChanged: () => setState(() {}),
          onResend: _resendCode,
          onContinue: _continue,
        ),
      ),
    );
  }
}
