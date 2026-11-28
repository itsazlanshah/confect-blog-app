import 'package:flutter/material.dart';
import 'package:confect_app/core/models/article_model.dart';

class BlogInteractionBar extends StatelessWidget {
  const BlogInteractionBar({
    super.key,
    required this.article,
    required this.likesCount,
    required this.commentsCount,
    required this.shareCount,
    required this.backgroundColor,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onBookmark,
  });

  final ArticleModel article;
  final int likesCount;
  final int commentsCount;
  final int shareCount;
  final Color backgroundColor;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onBookmark;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: backgroundColor,
      child: Row(
        children: [
          IconButton(
            onPressed: onLike,
            icon: Icon(
              article.isLiked ? Icons.favorite : Icons.favorite_border,
              color: article.isLiked
                  ? const Color(0xFFEF4444)
                  : _inactiveColor(context),
            ),
          ),
          Text(
            _formatCount(likesCount),
            style: TextStyle(color: _inactiveColor(context)),
          ),
          const SizedBox(width: 18),
          InkWell(
            onTap: onComment,
            borderRadius: BorderRadius.circular(20),
            child: Row(
              children: [
                Icon(
                  Icons.mode_comment_outlined,
                  color: _inactiveColor(context),
                ),
                const SizedBox(width: 7),
                Text(
                  _formatCount(commentsCount),
                  style: TextStyle(color: _inactiveColor(context)),
                ),
              ],
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onShare,
            icon: Icon(Icons.share_outlined, color: _inactiveColor(context)),
            tooltip: 'Share',
          ),
          Text('$shareCount', style: TextStyle(color: _inactiveColor(context))),
          IconButton(
            onPressed: onBookmark,
            icon: Icon(
              article.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: article.isBookmarked
                  ? const Color(0xFFFFE600)
                  : _inactiveColor(context),
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) =>
      count >= 1000 ? '${(count / 1000).toStringAsFixed(1)}k' : '$count';

  Color _inactiveColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white70
      : const Color(0xFF555555);
}
