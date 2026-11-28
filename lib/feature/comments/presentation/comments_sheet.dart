import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_mention_controller.dart';
import 'package:confect_app/feature/comments/widget/comment_sheet_panel.dart';

class CommentsSheet extends StatefulWidget {
  const CommentsSheet({
    super.key,
    required this.blogId,
    required this.onCommentAdded,
  });

  final String blogId;
  final VoidCallback onCommentAdded;

  static Future<void> show(
    BuildContext context, {
    required String blogId,
    required VoidCallback onCommentAdded,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .45),
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) =>
          CommentsSheet(blogId: blogId, onCommentAdded: onCommentAdded),
    );
  }

  @override
  State<CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<CommentsSheet> {
  late final CommentMentionController _mentions;
  final _inputFocusNode = FocusNode();
  final Set<String> _expandedCommentIds = {};
  CommentModel? _replyingToComment;
  late List<CommentModel> _comments;
  TextEditingController get _commentController => _mentions.textController;

  @override
  void initState() {
    super.initState();
    _comments = MockCommentsRepository.getComments(widget.blogId);
    _mentions = CommentMentionController()..addListener(_onMentionStateChanged);
  }

  void _onMentionStateChanged() => setState(() {});

  @override
  void dispose() {
    _mentions
      ..removeListener(_onMentionStateChanged)
      ..dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  void _toggleReplies(CommentModel comment) {
    setState(() {
      if (!_expandedCommentIds.add(comment.id)) {
        _expandedCommentIds.remove(comment.id);
      }
    });
  }

  void _startReply(CommentModel comment) {
    setState(() => _replyingToComment = comment);
    _inputFocusNode.requestFocus();
  }

  void _selectMention(String user) {
    _mentions.select(user);
    _inputFocusNode.requestFocus();
  }

  void _submitComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    try {
      final replyingTo = _replyingToComment;
      if (replyingTo == null) {
        MockCommentsRepository.addComment(
          widget.blogId,
          text,
          MockAuthRepository.currentUser,
        );
        widget.onCommentAdded();
      } else {
        MockCommentsRepository.addReply(
          blogId: widget.blogId,
          commentId: replyingTo.id,
          text: text,
          user: MockAuthRepository.currentUser,
        );
      }
      setState(() {
        _comments = MockCommentsRepository.getComments(widget.blogId);
        if (replyingTo != null) {
          _expandedCommentIds.add(replyingTo.id);
        }
        _replyingToComment = null;
        _commentController.clear();
      });
    } on ArgumentError catch (error) {
      AppFloatingNotification.show(
        context,
        message: error.message?.toString() ?? 'Invalid comment',
        icon: Icons.error_outline_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CommentSheetPanel(
      comments: _comments,
      expandedCommentIds: _expandedCommentIds,
      onToggleReplies: _toggleReplies,
      onReplyTap: _startReply,
      onToggleNestedReplies: _toggleReplies,
      onNestedReplyTap: _startReply,
      controller: _commentController,
      focusNode: _inputFocusNode,
      hintText: _replyingToComment == null
          ? 'Write your comment'
          : 'Reply to @${_replyingToComment!.authorName}...',
      onSend: _submitComment,
      showMentions: _mentions.showMentions,
      mentionSuggestions: MockCommentsRepository.getMatchingUsers(
        _mentions.mentionQuery,
      ),
      onMentionSelected: _selectMention,
    );
  }
}
