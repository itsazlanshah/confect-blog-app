import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';

class CommentActionSheet extends StatelessWidget {
  const CommentActionSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      isScrollControlled: true,
      builder: (_) => const CommentActionSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0C0C0E),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFF1E1E22)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _CommentMenuAction(
                  label: 'Report This Comment',
                  color: const Color(0xFFFF3B30),
                  onTap: () {
                    Navigator.pop(context);
                    AppFloatingNotification.show(
                      context,
                      message: 'Comment reported',
                      icon: Icons.flag_outlined,
                    );
                  },
                ),
                const _CommentMenuDivider(),
                _CommentMenuAction(
                  label: 'Block User',
                  color: const Color(0xFFFF3B30),
                  onTap: () {
                    Navigator.pop(context);
                    AppFloatingNotification.show(
                      context,
                      message: 'User blocked',
                      icon: Icons.block_rounded,
                    );
                  },
                ),
                const _CommentMenuDivider(),
                _CommentMenuAction(
                  label: 'Dismiss',
                  color: const Color(0xFF2979FF),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CommentMenuAction extends StatelessWidget {
  const _CommentMenuAction({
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

class _CommentMenuDivider extends StatelessWidget {
  const _CommentMenuDivider();

  @override
  Widget build(BuildContext context) =>
      const Divider(color: Color(0xFF1E1E22), height: 1, thickness: 1);
}
