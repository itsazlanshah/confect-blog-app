import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_action_sheet.dart';
import 'package:confect_app/feature/comments/widget/comment_avatar.dart';
import 'package:confect_app/feature/comments/widget/comment_actions_row.dart';
import 'package:confect_app/feature/comments/widget/inline_reply_thread.dart';

class CommentTile extends StatelessWidget {
  const CommentTile({
    super.key,
    required this.comment,
    required this.isExpanded,
    required this.onToggleReplies,
    required this.onReplyTap,
    required this.expandedCommentIds,
    required this.onToggleNestedReplies,
    required this.onNestedReplyTap,
    this.showReplyActions = true,
  });

  final CommentModel comment;
  final bool isExpanded;
  final VoidCallback onToggleReplies;
  final VoidCallback onReplyTap;
  final Set<String> expandedCommentIds;
  final ValueChanged<CommentModel> onToggleNestedReplies;
  final ValueChanged<CommentModel> onNestedReplyTap;
  final bool showReplyActions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CommentAvatar(initials: comment.authorInitials),
            const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      comment.authorName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFF4F4F5),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        letterSpacing: -.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    comment.timeAgo,
                    style: const TextStyle(
                      color: Color(0xFF71717A),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => CommentActionSheet.show(context),
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.more_horiz,
                color: Color(0xFF71717A),
                size: 20,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          comment.text,
          style: const TextStyle(
            color: Color(0xFFA1A1AA),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        CommentActionsRow(
          comment: comment,
          showReplyActions: showReplyActions,
          isExpanded: isExpanded,
          onToggleReplies: onToggleReplies,
          onReplyTap: onReplyTap,
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: isExpanded
              ? InlineReplyThread(
                  replies: comment.replies,
                  expandedCommentIds: expandedCommentIds,
                  onToggleReplies: onToggleNestedReplies,
                  onReplyTap: onNestedReplyTap,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
