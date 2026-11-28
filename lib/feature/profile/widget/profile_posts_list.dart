import 'package:flutter/material.dart';
import 'package:confect_app/core/theme/app_colors.dart';
import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/feature/profile/widget/profile_screen_widgets.dart';
import 'package:confect_app/feature/profile/widget/user_post_item.dart';

class ProfilePostsList extends StatelessWidget {
  const ProfilePostsList({
    super.key,
    required this.posts,
    required this.onDelete,
    required this.onSignOut,
  });

  final List<ArticleModel> posts;
  final ValueChanged<int> onDelete;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        if (posts.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                'No posts yet.',
                style: TextStyle(color: Color(0xFF8E8E93)),
              ),
            ),
          )
        else
          for (var index = 0; index < posts.length; index++)
            Dismissible(
              key: ValueKey(posts[index].id),
              direction: DismissDirection.endToStart,
              background: ProfileDeleteBackground(
                onPressed: () => onDelete(index),
              ),
              onDismissed: (_) => onDelete(index),
              child: UserPostItem(article: posts[index]),
            ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: onSignOut,
            icon: const Icon(Icons.logout_rounded, color: AppColors.signOutRed),
            label: const Text(
              'Sign Out',
              style: TextStyle(
                color: AppColors.signOutRed,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1A1A),
              side: const BorderSide(color: Color(0xFF2A2A2A)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
