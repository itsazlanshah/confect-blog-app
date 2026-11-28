import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';

class ProfileNavigation extends StatelessWidget {
  const ProfileNavigation({super.key, required this.handle});
  final String handle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(alignment: Alignment.centerLeft, child: AppBackButton()),
          Text(
            handle,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class ProfilePostsHeading extends StatelessWidget {
  const ProfilePostsHeading({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 14, bottom: 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF1A1A1C))),
      ),
      child: Text(
        'POST FROM $name',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class ProfileDeleteBackground extends StatelessWidget {
  const ProfileDeleteBackground({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      color: Colors.black,
      child: IconButton(
        onPressed: onPressed,
        icon: const Icon(
          Icons.delete_outline_rounded,
          color: Color(0xFFE53935),
          size: 26,
        ),
      ),
    );
  }
}
