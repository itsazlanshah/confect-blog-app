import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/feature/auth/widget/otp_box_field.dart';

class VerificationCodeContent extends StatelessWidget {
  const VerificationCodeContent({
    super.key,
    required this.email,
    required this.controllers,
    required this.focusNodes,
    required this.secondsRemaining,
    required this.isResending,
    required this.isCodeComplete,
    required this.onDigitChanged,
    required this.onFocusChanged,
    required this.onResend,
    required this.onContinue,
  });

  final String email;
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final int secondsRemaining;
  final bool isResending;
  final bool isCodeComplete;
  final ValueChanged<int> onDigitChanged;
  final VoidCallback onFocusChanged;
  final VoidCallback onResend;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final timeLabel = '0:${secondsRemaining.toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppBackButton(),
          const SizedBox(height: 36),
          const Text(
            'Verification Code',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF171725),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'We send code to $email',
            style: const TextStyle(fontSize: 15, color: Color(0xFF696974)),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(controllers.length, (index) {
              return OtpBoxField(
                controller: controllers[index],
                focusNode: focusNodes[index],
                isFocused: focusNodes[index].hasFocus,
                onChanged: (_) => onDigitChanged(index),
                onFocusChanged: (_) => onFocusChanged(),
                onBackspace: () {
                  if (index > 0) focusNodes[index - 1].requestFocus();
                },
              );
            }),
          ),
          const SizedBox(height: 44),
          Center(
            child: secondsRemaining > 0
                ? Text(
                    'Resend In $timeLabel',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF9CA3AF),
                    ),
                  )
                : TextButton(
                    onPressed: isResending ? null : onResend,
                    child: const Text(
                      'Resend Code',
                      style: TextStyle(color: Color(0xFF9D62FF)),
                    ),
                  ),
          ),
          const Spacer(),
          _VerificationContinueButton(
            isEnabled: isCodeComplete,
            onPressed: onContinue,
          ),
        ],
      ),
    );
  }
}

class _VerificationContinueButton extends StatelessWidget {
  const _VerificationContinueButton({
    required this.isEnabled,
    required this.onPressed,
  });

  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF9E62FE),
          disabledBackgroundColor: const Color(0xFFD5BEFB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Continue',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
