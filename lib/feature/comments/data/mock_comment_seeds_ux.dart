import 'package:confect_app/feature/comments/domain/comment_model.dart';

class MockUxCommentSeeds {
  static List<CommentModel> forBlog(String id) => [
    CommentModel(
      id: '${id}_comment_adom',
      blogId: id,
      authorName: 'Adom Shafi',
      timeAgo: '20 min ago',
      text:
          'This is very useful blog post, I love this! Thank you @mansur for explaining why UX research matters before choosing the UI.',
      likesCount: 126,
      replies: [
        CommentModel(
          id: '${id}_reply_mansurul',
          blogId: id,
          authorName: 'Mansurul Haque',
          timeAgo: '1 day ago',
          text: 'Thank You @adom_shafi for this kind comments...',
          likesCount: 8,
        ),
        CommentModel(
          id: '${id}_reply_fatima',
          blogId: id,
          authorName: 'Fatima Noor',
          timeAgo: '15 min ago',
          text:
              'Starting with research has helped our team make better decisions too.',
          likesCount: 3,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_sami',
      blogId: id,
      authorName: 'Sami Ahmed',
      timeAgo: '1 day ago',
      text:
          'Researching the UX first has really improved my design work. Understanding the user helps reduce cognitive load and makes every screen feel easier to use.',
      likesCount: 126,
      replies: [
        CommentModel(
          id: '${id}_reply_lena',
          blogId: id,
          authorName: 'Lena Park',
          timeAgo: '18 hours ago',
          text: 'Same here. Testing early often catches confusing flows.',
          likesCount: 4,
        ),
        CommentModel(
          id: '${id}_reply_omar',
          blogId: id,
          authorName: 'Omar Ali',
          timeAgo: '16 hours ago',
          text: 'Reducing cognitive load is such a useful way to frame it.',
          likesCount: 2,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_mahdi',
      blogId: id,
      authorName: 'Mahdi Ahmed',
      timeAgo: '1 day ago',
      text:
          'The part about design hierarchy stood out to me. A clear order helps people find what they need without making the interface feel busy.',
      likesCount: 42,
      replies: [
        CommentModel(
          id: '${id}_reply_nina',
          blogId: id,
          authorName: 'Nina Patel',
          timeAgo: '20 hours ago',
          text: 'A clear type scale makes a big difference here.',
          likesCount: 5,
        ),
        CommentModel(
          id: '${id}_reply_jules',
          blogId: id,
          authorName: 'Jules Martin',
          timeAgo: '19 hours ago',
          text: 'Agreed, hierarchy can guide without adding more UI.',
          likesCount: 1,
        ),
      ],
    ),
  ];
}
