import 'package:flutter/material.dart';

class CommentAvatar extends StatelessWidget {
  const CommentAvatar({super.key, required this.initials, this.size = 36});

  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: const EdgeInsets.all(1),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0xFF27272A)),
    ),
    child: CircleAvatar(
      backgroundColor: const Color(0xFF18181B),
      child: Text(
        initials,
        style: const TextStyle(
          color: Color(0xFFB88CFF),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    ),
  );
}
