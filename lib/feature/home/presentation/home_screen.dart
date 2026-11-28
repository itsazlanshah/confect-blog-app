import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_bottom_nav_bar.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/core/widgets/display_settings_sheet.dart';
import 'package:confect_app/feature/blog/presentation/blog_detail_screen.dart';
import 'package:confect_app/feature/comments/data/mock_comments_repository.dart';
import 'package:confect_app/feature/home/data/mock_feed_repository.dart';
import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/feature/home/widget/home_feed_content.dart';
import 'package:confect_app/feature/profile/presentation/profile_screen.dart';
import 'package:confect_app/feature/topic_selection/data/mock_topics_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ArticleModel> _articles = [];
  List<String> _categories = [];
  int _selectedTab = 0;
  String _selectedCategory = '';

  @override
  void initState() {
    super.initState();
    _categories = MockTopicsRepository.getSelectedTopics();
    _selectedCategory = _categories.isEmpty ? '' : _categories.first;
    _articles = _followingArticles();
  }

  List<ArticleModel> _followingArticles() => [
    ...MockFeedRepository.getFollowingArticles(),
    ...MockFeedRepository.getTrendingArticles(),
  ];

  void _selectTab(int index) {
    if (index == 0) {
      setState(() {
        _selectedTab = index;
        _articles = _followingArticles();
      });
    } else if (index == 2) {
      setState(() {
        _selectedTab = index;
        _articles = MockFeedRepository.getSavedArticles();
      });
    } else {
      setState(() => _selectedTab = index);
    }
  }

  void _toggleBookmark(String id) {
    try {
      MockFeedRepository.toggleBookmark(id);
      setState(() {
        _articles = _selectedTab == 2
            ? MockFeedRepository.getSavedArticles()
            : _followingArticles();
      });
    } on Exception catch (error) {
      if (!mounted) return;
      AppFloatingNotification.show(
        context,
        message: error.toString(),
        icon: Icons.error_outline_rounded,
      );
    }
  }

  Future<void> _openArticle(ArticleModel article) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BlogDetailScreen(article: article),
      ),
    );
    if (!mounted) return;
    setState(() {
      _articles = _selectedTab == 2
          ? MockFeedRepository.getSavedArticles()
          : _followingArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0C0C),
      body: SafeArea(
        bottom: false,
        child: HomeFeedContent(
          articles: _articles,
          commentCountFor: MockCommentsRepository.getCommentCount,
          isBookmarks: _selectedTab == 2,
          categories: _categories,
          selectedCategory: _selectedCategory,
          onCategorySelected: (category) =>
              setState(() => _selectedCategory = category),
          onBookmark: _toggleBookmark,
          onArticleTap: _openArticle,
          onProfileTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: _selectedTab,
        onSelected: _selectTab,
        onCreate: () {},
        onSettings: () => DisplaySettingsSheet.show(context),
      ),
    );
  }
}
