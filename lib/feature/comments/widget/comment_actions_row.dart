import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';

class CommentActionsRow extends StatefulWidget {
  const CommentActionsRow({
    super.key,
    required this.comment,
    required this.showReplyActions,
    required this.isExpanded,
    required this.onToggleReplies,
    required this.onReplyTap,
  });

  final CommentModel comment;
  final bool showReplyActions;
  final bool isExpanded;
  final VoidCallback onToggleReplies;
  final VoidCallback onReplyTap;

  @override
  State<CommentActionsRow> createState() => _CommentActionsRowState();
}

class _CommentActionsRowState extends State<CommentActionsRow> {
  @override
  Widget build(BuildContext context) {
    final comment = widget.comment;
    return Row(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            MockCommentsRepository.toggleLike(comment.id);
            setState(() {});
          },
          child: Row(
            children: [
              Icon(
                comment.isLiked ? Icons.favorite : Icons.favorite_border,
                color: comment.isLiked
                    ? const Color(0xFFEF4444)
                    : const Color(0xFF9A9AA0),
                size: 17,
              ),
              const SizedBox(width: 5),
              Text(
                '${comment.likesCount}',
                style: const TextStyle(color: Color(0xFF9A9AA0), fontSize: 11),
              ),
            ],
          ),
        ),
        if (widget.showReplyActions) ...[
          const SizedBox(width: 18),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onReplyTap,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Reply',
                style: TextStyle(color: Color(0xFF9A9AA0), fontSize: 11),
              ),
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onToggleReplies,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                '${comment.repliesCount} '
                '${comment.repliesCount == 1 ? 'Reply' : 'Replies'}',
                style: const TextStyle(color: Color(0xFF9A9AA0), fontSize: 11),
              ),
            ),
          ),
        ],
        const Spacer(),
        if (widget.showReplyActions && comment.replies.isNotEmpty)
          Semantics(
            button: true,
            label: widget.isExpanded ? 'Hide Replies' : 'See All Replies',
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onToggleReplies,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Text(
                  widget.isExpanded ? 'Hide Replies' : 'See All Replies',
                  style: const TextStyle(
                    color: Color(0xFF22C55E),
                    fontSize: 11,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
