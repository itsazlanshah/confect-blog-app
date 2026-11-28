import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';
import 'package:confect_app/feature/comments/widget/comment_input.dart';
import 'package:confect_app/feature/comments/widget/comment_mention_dropdown.dart';
import 'package:confect_app/feature/comments/widget/comment_tile.dart';

class CommentSheetPanel extends StatelessWidget {
  const CommentSheetPanel({
    super.key,
    required this.comments,
    required this.expandedCommentIds,
    required this.onToggleReplies,
    required this.onReplyTap,
    required this.onToggleNestedReplies,
    required this.onNestedReplyTap,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.onSend,
    required this.showMentions,
    required this.mentionSuggestions,
    required this.onMentionSelected,
  });

  final List<CommentModel> comments;
  final Set<String> expandedCommentIds;
  final ValueChanged<CommentModel> onToggleReplies;
  final ValueChanged<CommentModel> onReplyTap;
  final ValueChanged<CommentModel> onToggleNestedReplies;
  final ValueChanged<CommentModel> onNestedReplyTap;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final VoidCallback onSend;
  final bool showMentions;
  final List<String> mentionSuggestions;
  final ValueChanged<String> onMentionSelected;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: DraggableScrollableSheet(
        initialChildSize: .82,
        minChildSize: .55,
        maxChildSize: .95,
        expand: false,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Color(0xFF000000),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 8),
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3F3F46),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: Row(
                      children: [
                        const Text(
                          'Comments',
                          style: TextStyle(
                            color: Color(0xFFF4F4F5),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          '${comments.length}',
                          style: const TextStyle(
                            color: Color(0xFF71717A),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                      itemCount: comments.length,
                      itemBuilder: (context, index) {
                        final comment = comments[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index == comments.length - 1 ? 0 : 24,
                          ),
                          child: CommentTile(
                            comment: comment,
                            isExpanded: expandedCommentIds.contains(comment.id),
                            onToggleReplies: () => onToggleReplies(comment),
                            onReplyTap: () => onReplyTap(comment),
                            expandedCommentIds: expandedCommentIds,
                            onToggleNestedReplies: onToggleNestedReplies,
                            onNestedReplyTap: onNestedReplyTap,
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF000000),
                      border: Border(top: BorderSide(color: Color(0xFF18181B))),
                    ),
                    child: CommentInput(
                      controller: controller,
                      onSend: onSend,
                      borderless: true,
                      focusNode: focusNode,
                      hintText: hintText,
                    ),
                  ),
                ],
              ),
              if (showMentions && mentionSuggestions.isNotEmpty)
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 76 + MediaQuery.viewInsetsOf(context).bottom,
                  child: CommentMentionDropdown(
                    users: mentionSuggestions,
                    onSelected: onMentionSelected,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
