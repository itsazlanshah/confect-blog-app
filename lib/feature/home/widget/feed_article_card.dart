import 'package:flutter/material.dart';
import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/feature/home/widget/feed_comment_count.dart';

class FeedArticleCard extends StatelessWidget {
  const FeedArticleCard({
    super.key,
    required this.article,
    required this.commentsCount,
    required this.onBookmark,
    required this.onArticleTap,
  });

  final ArticleModel article;
  final int commentsCount;
  final VoidCallback onBookmark;
  final VoidCallback onArticleTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 19,
                backgroundColor: const Color(0xFF303036),
                child: Text(
                  article.authorInitials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.authorName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${article.date}  ·  ${article.topic}',
                      style: const TextStyle(
                        color: Color(0xFF9E9E9E),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: onArticleTap,
            child: Text(
              article.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                height: 1.3,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          if (article.snippet case final snippet?)
            Text(
              snippet,
              style: const TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 14,
                height: 1.4,
              ),
            ),
          if (article.quote case final quote?) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: Color(0xFF9D65FF), width: 3),
                ),
              ),
              child: Text(
                quote,
                style: const TextStyle(
                  color: Color(0xFFE0E0E0),
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  height: 1.4,
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Read Time: ${article.readTimeMinutes} min',
                    style: const TextStyle(
                      color: Color(0xFF00DD4B),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 14),
                  FeedCommentCount(count: commentsCount),
                ],
              ),
              IconButton(
                onPressed: onBookmark,
                icon: Icon(
                  article.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: article.isBookmarked
                      ? const Color(0xFFFFE600)
                      : const Color(0xFF9E9E9E),
                ),
                tooltip: article.isBookmarked ? 'Remove bookmark' : 'Bookmark',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
