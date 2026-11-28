import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/core/widgets/display_settings_sheet.dart';
import 'package:confect_app/feature/blog/widget/blog_menu_action.dart';

class BlogMenuSheet extends StatelessWidget {
  const BlogMenuSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      isScrollControlled: true,
      builder: (_) => const BlogMenuSheet(),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0C0C0E),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  children: [
                    BlogMenuAction(
                      label: 'Display Settings',
                      color: const Color(0xFF2979FF),
                      onTap: () {
                        Navigator.pop(context);
                        DisplaySettingsSheet.show(context);
                      },
                    ),
                    const BlogMenuDivider(),
                    BlogMenuAction(
                      label: 'Follow This Author',
                      color: const Color(0xFF2979FF),
                      onTap: () => _closeAndNotify(
                        context,
                        'You are now following this author',
                        Icons.check_circle_outline_rounded,
                      ),
                    ),
                    const BlogMenuDivider(),
                    BlogMenuAction(
                      label: 'Block Author',
                      color: const Color(0xFFFF3B30),
                      onTap: () => _closeAndNotify(
                        context,
                        'Author has been blocked',
                        Icons.block_rounded,
                      ),
                    ),
                    const BlogMenuDivider(),
                    BlogMenuAction(
                      label: 'Report This Blog',
                      color: const Color(0xFFFF3B30),
                      onTap: () => _closeAndNotify(
                        context,
                        'Blog reported successfully',
                        Icons.flag_outlined,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF0C0C0E),
                    foregroundColor: const Color(0xFF2979FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _closeAndNotify(BuildContext context, String message, IconData icon) {
  Navigator.pop(context);
  AppFloatingNotification.show(context, message: message, icon: icon);
}
