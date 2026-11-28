import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_reply_tile.dart';

class InlineReplyThread extends StatelessWidget {
  const InlineReplyThread({
    super.key,
    required this.replies,
    required this.expandedCommentIds,
    required this.onToggleReplies,
    required this.onReplyTap,
  });

  final List<CommentModel> replies;
  final Set<String> expandedCommentIds;
  final ValueChanged<CommentModel> onToggleReplies;
  final ValueChanged<CommentModel> onReplyTap;

  @override
  Widget build(BuildContext context) {
    if (replies.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(left: 17, top: 8),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 4,
            child: Container(width: 1.5, color: const Color(0xFF27272A)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Column(
              children: [
                for (final reply in replies)
                  CommentReplyTile(
                    reply: reply,
                    indent: 0,
                    expandedCommentIds: expandedCommentIds,
                    onToggleReplies: onToggleReplies,
                    onReplyTap: onReplyTap,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
