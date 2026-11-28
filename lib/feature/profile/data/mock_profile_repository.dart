import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/feature/profile/domain/profile_model.dart';

class MockProfileRepository {
  static const ProfileModel profile = ProfileModel(
    name: 'Adom Shafi',
    handle: '@adom007',
    bio: 'App Designer at UI Hut',
    avatarUrl: '',
    followers: 23000,
    following: 10,
    posts: 3,
  );

  static final List<ArticleModel> userPosts = [
    ArticleModel(
      id: 'profile_uber',
      title: 'End Of The Line For Uber',
      authorName: 'Adom Shafi',
      date: '8/18/2021',
      topic: 'Business',
      snippet: 'Why Uber Is Gone?',
      quote: '',
      readTimeMinutes: 7,
    ),
    ArticleModel(
      id: 'profile_community',
      title: 'Building Community....',
      authorName: 'Adom Shafi',
      date: '8/18/2021',
      topic: 'Community',
      snippet: 'Why Need Better Community?',
      quote: '',
      readTimeMinutes: 7,
    ),
    ArticleModel(
      id: 'profile_ux',
      title: 'Why UX Is More.....',
      authorName: 'Adom Shafi',
      date: '8/18/2021',
      topic: 'UX Design',
      snippet: 'Why You Need UX In Design?',
      quote: '',
      readTimeMinutes: 7,
    ),
  ];

  static Future<ProfileModel> getProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return profile;
  }

  static Future<List<ArticleModel>> getUserPosts() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(userPosts);
  }

  static Future<ArticleModel?> deletePost(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final index = userPosts.indexWhere((post) => post.id == id);
    if (index < 0) return null;
    return userPosts.removeAt(index);
  }

  static void restorePost(ArticleModel post, int index) {
    if (userPosts.any((existing) => existing.id == post.id)) return;
    final restoreIndex = index > userPosts.length ? userPosts.length : index;
    userPosts.insert(restoreIndex, post);
  }
}
