import 'package:confect_app/feature/comments/data/mock_comment_seeds_community.dart';
import 'package:confect_app/feature/comments/data/mock_comment_seeds_design.dart';
import 'package:confect_app/feature/comments/data/mock_comment_seeds_ux.dart';
import 'package:confect_app/feature/comments/domain/comment_model.dart';

class MockCommentSeeds {
  static List<CommentModel> forBlog(String blogId) {
    if (blogId == 'art_1' || blogId == 'article_001') {
      return MockUxCommentSeeds.forBlog(blogId);
    }
    if (blogId == 'art_2' ||
        blogId == 'article_002' ||
        blogId == 'art_3' ||
        blogId == 'article_003') {
      return MockDesignCommentSeeds.forBlog(blogId);
    }
    if (blogId == 'art_4' ||
        blogId == 'article_004' ||
        blogId == 'art_5' ||
        blogId == 'article_005') {
      return MockCommunityCommentSeeds.forBlog(blogId);
    }
    return [];
  }
}
