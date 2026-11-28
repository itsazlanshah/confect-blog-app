import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_thread_header.dart';
import 'package:confect_app/feature/comments/widget/comment_input.dart';
import 'package:confect_app/feature/comments/widget/comment_reply_tile.dart';

class CommentRepliesSheet extends StatefulWidget {
  const CommentRepliesSheet({
    super.key,
    required this.blogId,
    required this.comment,
    required this.onReplyAdded,
  });

  final String blogId;
  final CommentModel comment;
  final VoidCallback onReplyAdded;

  static Future<void> show(
    BuildContext context, {
    required String blogId,
    required CommentModel comment,
    required VoidCallback onReplyAdded,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .45),
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => CommentRepliesSheet(
        blogId: blogId,
        comment: comment,
        onReplyAdded: onReplyAdded,
      ),
    );
  }

  @override
  State<CommentRepliesSheet> createState() => _CommentRepliesSheetState();
}

class _CommentRepliesSheetState extends State<CommentRepliesSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendReply() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    try {
      MockCommentsRepository.addReply(
        blogId: widget.blogId,
        commentId: widget.comment.id,
        text: text,
        user: MockAuthRepository.currentUser,
      );
      setState(_controller.clear);
      widget.onReplyAdded();
    } on ArgumentError catch (error) {
      AppFloatingNotification.show(
        context,
        message: error.message?.toString() ?? 'Invalid reply',
        icon: Icons.error_outline_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: DraggableScrollableSheet(
        initialChildSize: .78,
        minChildSize: .5,
        maxChildSize: .94,
        expand: false,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Color(0xFF0C0C0E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF55555B),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 16),
              CommentParentCard(comment: widget.comment),
              CommentThreadHeader(replyCount: widget.comment.replies.length),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.only(bottom: 12),
                  itemCount: widget.comment.replies.length,
                  itemBuilder: (context, index) => CommentReplyTile(
                    reply: widget.comment.replies[index],
                    indent: 18,
                    expandedCommentIds: const {},
                    onToggleReplies: (_) {},
                    onReplyTap: (_) {},
                    showReplyActions: false,
                  ),
                ),
              ),
              CommentInput(
                controller: _controller,
                hintText: 'Reply to @${widget.comment.authorName}...',
                onSend: _sendReply,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
