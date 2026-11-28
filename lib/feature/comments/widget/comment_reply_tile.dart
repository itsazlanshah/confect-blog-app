import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_actions_row.dart';
import 'package:confect_app/feature/comments/widget/comment_avatar.dart';
import 'package:confect_app/feature/comments/widget/inline_reply_thread.dart';

class CommentReplyTile extends StatelessWidget {
  const CommentReplyTile({
    super.key,
    required this.reply,
    required this.expandedCommentIds,
    required this.onToggleReplies,
    required this.onReplyTap,
    this.showReplyActions = true,
    this.indent = 30,
  });

  final CommentModel reply;
  final double indent;
  final Set<String> expandedCommentIds;
  final ValueChanged<CommentModel> onToggleReplies;
  final ValueChanged<CommentModel> onReplyTap;
  final bool showReplyActions;

  @override
  Widget build(BuildContext context) {
    final isExpanded = expandedCommentIds.contains(reply.id);
    return Padding(
      padding: EdgeInsets.only(left: indent, top: 10, right: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommentAvatar(initials: reply.authorInitials, size: 30),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${reply.authorName}  ·  ${reply.timeAgo}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      reply.text,
                      style: const TextStyle(
                        color: Color(0xFFD1D1D4),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    CommentActionsRow(
                      comment: reply,
                      showReplyActions: showReplyActions,
                      isExpanded: isExpanded,
                      onToggleReplies: () => onToggleReplies(reply),
                      onReplyTap: () => onReplyTap(reply),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: isExpanded
                ? InlineReplyThread(
                    replies: reply.replies,
                    expandedCommentIds: expandedCommentIds,
                    onToggleReplies: onToggleReplies,
                    onReplyTap: onReplyTap,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
