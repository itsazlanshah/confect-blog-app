import 'package:flutter/material.dart';
import 'package:confect_app/feature/auth/data/mock_auth_repository.dart';
import 'package:confect_app/core/models/article_model.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/onboarding/presentation/onboarding_screen.dart';
import 'package:confect_app/feature/profile/data/mock_profile_repository.dart';
import 'package:confect_app/feature/profile/domain/profile_model.dart';
import 'package:confect_app/feature/profile/widget/profile_header.dart';
import 'package:confect_app/feature/profile/widget/profile_posts_list.dart';
import 'package:confect_app/feature/profile/widget/profile_screen_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<ArticleModel> _posts = List.of(MockProfileRepository.userPosts);
  ArticleModel? _recentlyDeletedPost;
  int? _recentlyDeletedIndex;
  Future<void> _handleDelete(int index) async {
    if (index < 0 || index >= _posts.length) return;
    final post = _posts[index];
    setState(() {
      _posts.removeAt(index);
      _recentlyDeletedPost = post;
      _recentlyDeletedIndex = index;
    });

    final deletion = MockProfileRepository.deletePost(post.id);
    final deletedPost = await deletion;
    if (!mounted) return;
    if (deletedPost == null) {
      debugPrint('Could not delete profile post ${post.id}.');
      if (!_posts.any((item) => item.id == post.id)) {
        setState(() {
          _posts.insert(index.clamp(0, _posts.length), post);
          if (_recentlyDeletedPost?.id == post.id) {
            _recentlyDeletedPost = null;
            _recentlyDeletedIndex = null;
          }
        });
      }
      return;
    }
    if (_recentlyDeletedPost?.id == post.id) {
      AppFloatingNotification.show(
        context,
        message: 'Blog deleted',
        icon: Icons.delete_outline_rounded,
        actionLabel: 'UNDO',
        onAction: _undoDelete,
      );
    }
    if (_posts.any((item) => item.id == post.id)) {
      MockProfileRepository.restorePost(deletedPost, index);
    }
  }

  void _undoDelete() {
    final post = _recentlyDeletedPost;
    final index = _recentlyDeletedIndex;
    if (post == null || index == null) return;
    setState(() {
      _posts.insert(index.clamp(0, _posts.length), post);
      _recentlyDeletedPost = null;
      _recentlyDeletedIndex = null;
    });
    MockProfileRepository.restorePost(post, index);
    AppFloatingNotification.show(
      context,
      message: 'Blog deletion undone',
      icon: Icons.undo_rounded,
    );
  }

  void _signOut() {
    final messenger = ScaffoldMessenger.of(context);
    MockAuthRepository.signOut();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
      (route) => false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!messenger.mounted) return;
      AppFloatingNotification.showWithMessenger(
        messenger,
        message: 'Signed out successfully',
        icon: Icons.logout_rounded,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = MockAuthRepository.currentUser;
    final mockProfile = MockProfileRepository.profile;
    final fullName = user?.fullName ?? 'User';
    final profile = ProfileModel(
      name: fullName,
      handle: user?.username ?? '@user',
      bio: mockProfile.bio,
      avatarUrl: user?.avatarUrl ?? '',
      followers: mockProfile.followers,
      following: mockProfile.following,
      posts: _posts.length,
    );
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ProfileNavigation(handle: profile.handle),
                  const SizedBox(height: 12),
                  ProfileHeader(profile: profile, postCount: _posts.length),
                  const SizedBox(height: 24),
                  ProfilePostsHeading(
                    name: fullName.split(' ').first.toUpperCase(),
                  ),
                  Expanded(
                    child: ProfilePostsList(
                      posts: _posts,
                      onDelete: _handleDelete,
                      onSignOut: _signOut,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
