import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/blog/widget/blog_article_content.dart';
import 'package:confect_app/feature/blog/widget/blog_interaction_bar.dart';
import 'package:confect_app/feature/blog/widget/blog_menu_sheet.dart';
import 'package:confect_app/feature/comments/presentation/comments_sheet.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/core/models/article_model.dart';

class BlogDetailScreen extends StatefulWidget {
  const BlogDetailScreen({super.key, required this.article});

  final ArticleModel article;

  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  late final ArticleModel _article = widget.article;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final pageBackground = isDarkMode ? Colors.black : Colors.white;
    final headerTextColor = isDarkMode ? Colors.white : const Color(0xFF171717);
    final headerIconColor = isDarkMode
        ? Colors.white70
        : const Color(0xFF555555);
    final likes = _article.likesCount ?? 4200;
    final comments = MockCommentsRepository.getCommentCount(_article.id);
    final shares = _article.shareCount ?? 20;
    final subHeading = _article.subHeading ?? 'Design Insights & Strategy';
    final paragraphs =
        _article.paragraphs == null || _article.paragraphs!.isEmpty
        ? const [
            'Design principles shape intuitive experiences. By focusing on fundamental human interactions, digital products connect with people naturally and solve everyday problems effectively.',
            'A cohesive user journey aligns functional goals with visual clarity. When workflows are simplified, usability increases and readers engage with greater confidence.',
          ]
        : _article.paragraphs!;
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const AppBackButton(),
                  Text(
                    'Blog Post',
                    style: TextStyle(
                      color: headerTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => BlogMenuSheet.show(context),
                    icon: Icon(
                      Icons.more_horiz,
                      color: headerIconColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlogArticleContent(
                article: _article,
                subHeading: subHeading,
                paragraphs: paragraphs,
                isDarkMode: isDarkMode,
              ),
            ),
            BlogInteractionBar(
              article: _article,
              likesCount: likes,
              commentsCount: comments,
              shareCount: shares,
              backgroundColor: pageBackground,
              onLike: () => setState(_article.toggleLike),
              onComment: () => CommentsSheet.show(
                context,
                blogId: _article.id,
                onCommentAdded: () => setState(() {}),
              ),
              onShare: () => AppFloatingNotification.show(
                context,
                message: 'Link copied to clipboard',
                icon: Icons.link_rounded,
              ),
              onBookmark: () => setState(_article.toggleBookmark),
            ),
          ],
        ),
      ),
    );
  }
}
