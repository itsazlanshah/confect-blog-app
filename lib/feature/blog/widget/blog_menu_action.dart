import 'package:flutter/material.dart';

class BlogMenuAction extends StatelessWidget {
  const BlogMenuAction({
    super.key,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 54,
    child: InkWell(
      onTap: onTap,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.white.withValues(alpha: 0.05),
      splashColor: Colors.white.withValues(alpha: 0.05),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}

class BlogMenuDivider extends StatelessWidget {
  const BlogMenuDivider({super.key});

  @override
  Widget build(BuildContext context) =>
      const Divider(color: Color(0xFF1E1E22), height: 1, thickness: 1);
}
