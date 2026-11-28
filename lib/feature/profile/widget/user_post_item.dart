import 'package:flutter/material.dart';
import 'package:confect_app/core/models/article_model.dart';

class UserPostItem extends StatelessWidget {
  const UserPostItem({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final isUber = article.id == 'profile_uber';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isUber ? Colors.black : const Color(0xFF202024),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF262629)),
            ),
            child: isUber
                ? const Text(
                    'uber',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : const Icon(
                    Icons.article_outlined,
                    color: Color(0xFF9D65FF),
                    size: 28,
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  article.snippet ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF7C7C82),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Read Time : ${article.readTimeMinutes} min',
                  style: const TextStyle(
                    color: Color(0xFF00E676),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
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
