import 'package:confect_app/feature/auth/domain/user_model.dart';
import 'package:confect_app/feature/comments/data/mock_comment_seeds.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';

class MockCommentsRepository {
  static const List<String> _mentionableUsers = [
    'Mansurul Haque',
    'Mahdi Ahmed',
    'Moinul Haqe',
    'Mehrajul Islam',
    'Sami Ahmed',
    'Adom Shafi',
  ];

  static final Map<String, List<CommentModel>> _commentsByBlog = {
    for (final blogId in [
      'article_001',
      'article_002',
      'article_003',
      'article_004',
      'article_005',
    ])
      blogId: MockCommentSeeds.forBlog(blogId),
  };

  static List<CommentModel> getComments(String blogId) {
    final canonicalBlogId = _canonicalBlogId(blogId);
    return List.unmodifiable(
      _commentsByBlog.putIfAbsent(
        canonicalBlogId,
        () => MockCommentSeeds.forBlog(canonicalBlogId),
      ),
    );
  }

  static int getCommentCount(String blogId) => getComments(blogId).length;

  static List<String> getMatchingUsers(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return List.unmodifiable(_mentionableUsers);
    return List.unmodifiable(
      _mentionableUsers.where(
        (user) => user
            .toLowerCase()
            .split(' ')
            .any((namePart) => namePart.startsWith(normalizedQuery)),
      ),
    );
  }

  static CommentModel addComment(String blogId, String text, UserModel? user) {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw ArgumentError.value(text, 'text', 'Comment cannot be empty');
    }
    final canonicalBlogId = _canonicalBlogId(blogId);
    final comment = CommentModel(
      id: 'comment_${DateTime.now().microsecondsSinceEpoch}',
      blogId: canonicalBlogId,
      authorName: user?.fullName ?? 'Guest',
      timeAgo: 'Just now',
      text: trimmedText,
    );
    final comments = _commentsByBlog.putIfAbsent(
      canonicalBlogId,
      () => MockCommentSeeds.forBlog(canonicalBlogId),
    );
    comments.insert(0, comment);
    return comment;
  }

  static CommentModel addReply({
    required String blogId,
    required String commentId,
    required String text,
    UserModel? user,
  }) {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw ArgumentError.value(text, 'text', 'Reply cannot be empty');
    }
    final canonicalBlogId = _canonicalBlogId(blogId);
    final parent = _findComment(commentId);
    if (parent == null || parent.blogId != canonicalBlogId) {
      throw ArgumentError.value(commentId, 'commentId', 'Comment not found');
    }
    final reply = CommentModel(
      id: 'reply_${DateTime.now().microsecondsSinceEpoch}',
      blogId: canonicalBlogId,
      authorName: user?.fullName ?? 'Guest',
      timeAgo: 'Just now',
      text: trimmedText,
    );
    parent.replies.add(reply);
    return reply;
  }

  static void toggleLike(String commentId) {
    final comment = _findComment(commentId);
    if (comment == null) {
      throw ArgumentError.value(commentId, 'commentId', 'Comment not found');
    }
    comment
      ..isLiked = !comment.isLiked
      ..likesCount += comment.isLiked ? 1 : -1;
  }

  static CommentModel? _findComment(String id) {
    for (final comments in _commentsByBlog.values) {
      for (final comment in comments) {
        final found = _findInThread(comment, id);
        if (found != null) return found;
      }
    }
    return null;
  }

  static String _canonicalBlogId(String blogId) {
    final match = RegExp(r'^art_(\d)$').firstMatch(blogId);
    if (match == null) return blogId;
    return 'article_00${match.group(1)}';
  }

  static CommentModel? _findInThread(CommentModel comment, String id) {
    if (comment.id == id) return comment;
    for (final reply in comment.replies) {
      final found = _findInThread(reply, id);
      if (found != null) return found;
    }
    return null;
  }
}
