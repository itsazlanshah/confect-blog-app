import 'package:flutter/material.dart';
import 'package:confect_app/feature/blog/widget/blog_experience_diagram.dart';
import 'package:confect_app/core/models/article_model.dart';

class BlogArticleContent extends StatelessWidget {
  const BlogArticleContent({
    super.key,
    required this.article,
    required this.subHeading,
    required this.paragraphs,
    required this.isDarkMode,
  });

  final ArticleModel article;
  final String subHeading;
  final List<String> paragraphs;
  final bool isDarkMode;

  Color get _primaryTextColor =>
      isDarkMode ? Colors.white : const Color(0xFF171717);
  Color get _secondaryTextColor =>
      isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF5F6672);
  Color get _paragraphTextColor =>
      isDarkMode ? const Color(0xFFD1D5DB) : const Color(0xFF3F4650);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFF9D62FF).withValues(alpha: .25),
                child: Text(
                  article.authorInitials,
                  style: const TextStyle(
                    color: Color(0xFF9D62FF),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.authorName,
                    style: TextStyle(
                      color: _primaryTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Topic : ${article.topic}',
                    style: TextStyle(color: _secondaryTextColor, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            article.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: _primaryTextColor,
              height: 1.3,
              letterSpacing: -.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subHeading,
            style: TextStyle(
              color: _secondaryTextColor,
              fontSize: 15,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          _Paragraph(text: paragraphs.first, color: _paragraphTextColor),
          const SizedBox(height: 20),
          const BlogExperienceDiagram(),
          const SizedBox(height: 24),
          Text(
            'User Experience Strategy',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _primaryTextColor,
            ),
          ),
          const SizedBox(height: 10),
          for (final paragraph in paragraphs.skip(1)) ...[
            _Paragraph(text: paragraph, color: _paragraphTextColor),
            const SizedBox(height: 14),
          ],
          const SizedBox(height: 36),
        ],
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  const _Paragraph({required this.text, this.color = const Color(0xFFD1D5DB)});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: TextStyle(fontSize: 15, height: 1.6, color: color));
}
