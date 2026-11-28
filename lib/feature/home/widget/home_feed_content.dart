import 'package:flutter/material.dart';
import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/feature/home/widget/feed_article_card.dart';
import 'package:confect_app/feature/home/widget/feed_header.dart';
import 'package:confect_app/feature/home/widget/home_category_pills.dart';

class HomeFeedContent extends StatelessWidget {
  const HomeFeedContent({
    super.key,
    required this.articles,
    required this.commentCountFor,
    required this.isBookmarks,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onBookmark,
    required this.onProfileTap,
    required this.onArticleTap,
  });

  final List<ArticleModel> articles;
  final int Function(String articleId) commentCountFor;
  final bool isBookmarks;
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final ValueChanged<String> onBookmark;
  final VoidCallback onProfileTap;
  final ValueChanged<ArticleModel> onArticleTap;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      children: [
        FeedHeader(onProfileTap: onProfileTap),
        if (!isBookmarks) ...[
          const SizedBox(height: 10),
          HomeCategoryPills(
            categories: categories,
            selectedCategory: selectedCategory,
            onSelected: onCategorySelected,
          ),
          const SizedBox(height: 12),
        ],
        if (articles.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 72),
            child: Center(
              child: Text(
                isBookmarks ? 'No saved articles yet.' : 'No articles found.',
                style: const TextStyle(color: Color(0xFF9E9E9E)),
              ),
            ),
          )
        else
          for (var index = 0; index < articles.length; index++) ...[
            FeedArticleCard(
              article: articles[index],
              commentsCount: commentCountFor(articles[index].id),
              onBookmark: () => onBookmark(articles[index].id),
              onArticleTap: () => onArticleTap(articles[index]),
            ),
            if (index < articles.length - 1)
              const Divider(color: Color(0xFF1E1E1E), height: 36, thickness: 1),
          ],
      ],
    );
  }
}
