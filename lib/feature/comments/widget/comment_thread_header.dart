import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';

class CommentThreadHeader extends StatelessWidget {
  const CommentThreadHeader({super.key, required this.replyCount});

  final int replyCount;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
    child: Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFF29292D))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Replies ($replyCount)',
            style: const TextStyle(
              color: Color(0xFF9A9AA0),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFF29292D))),
      ],
    ),
  );
}

class CommentParentCard extends StatefulWidget {
  const CommentParentCard({super.key, required this.comment});

  final CommentModel comment;

  @override
  State<CommentParentCard> createState() => _CommentParentCardState();
}

class _CommentParentCardState extends State<CommentParentCard> {
  @override
  Widget build(BuildContext context) {
    final comment = widget.comment;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: const Color(0xFF29242F),
            child: Text(
              comment.authorInitials,
              style: const TextStyle(
                color: Color(0xFFB88CFF),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        comment.authorName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      comment.timeAgo,
                      style: const TextStyle(
                        color: Color(0xFF8A8A90),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  comment.text,
                  style: const TextStyle(
                    color: Color(0xFFE5E5E7),
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    MockCommentsRepository.toggleLike(comment.id);
                    setState(() {});
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        comment.isLiked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: comment.isLiked
                            ? const Color(0xFFEF4444)
                            : const Color(0xFF9A9AA0),
                        size: 16,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${comment.likesCount}',
                        style: const TextStyle(
                          color: Color(0xFF9A9AA0),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
