import 'package:confect_app/feature/comments/domain/comment_model.dart';

class MockCommunityCommentSeeds {
  static List<CommentModel> forBlog(String id) =>
      id == 'art_4' || id == 'article_004' ? _mobility(id) : _community(id);

  static List<CommentModel> _mobility(String id) => [
    CommentModel(
      id: '${id}_comment_jordan',
      blogId: id,
      authorName: 'Jordan Lee',
      timeAgo: '42 min ago',
      text:
          'Urban mobility is changing fast. Reliable connections between rideshare, transit, and walking routes matter more than ever.',
      likesCount: 78,
      replies: [
        CommentModel(
          id: '${id}_reply_amelia',
          blogId: id,
          authorName: 'Amelia Ford',
          timeAgo: '35 min ago',
          text: 'A smooth handoff between transit options saves so much time.',
          likesCount: 4,
        ),
        CommentModel(
          id: '${id}_reply_noah',
          blogId: id,
          authorName: 'Noah Grant',
          timeAgo: '28 min ago',
          text: 'Clear real-time updates would make those connections easier.',
          likesCount: 3,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_priya',
      blogId: id,
      authorName: 'Priya Nair',
      timeAgo: '1 day ago',
      text:
          'I hope future services focus on transparent pricing and better experiences for both riders and drivers.',
      likesCount: 39,
      replies: [
        CommentModel(
          id: '${id}_reply_michelle',
          blogId: id,
          authorName: 'Michelle Tran',
          timeAgo: '20 hours ago',
          text: 'Transparency makes a big difference for everyone involved.',
          likesCount: 2,
        ),
        CommentModel(
          id: '${id}_reply_ryan',
          blogId: id,
          authorName: 'Ryan Cole',
          timeAgo: '18 hours ago',
          text: 'Driver experience should be part of the design conversation.',
          likesCount: 3,
        ),
      ],
    ),
  ];

  static List<CommentModel> _community(String id) => [
    CommentModel(
      id: '${id}_comment_maya',
      blogId: id,
      authorName: 'Maya Chen',
      timeAgo: '25 min ago',
      text:
          'Clear guidelines and welcoming introductions make a huge difference when someone joins an online community for the first time.',
      likesCount: 105,
      replies: [
        CommentModel(
          id: '${id}_reply_sophie',
          blogId: id,
          authorName: 'Sophie Lane',
          timeAgo: '16 min ago',
          text: 'A friendly welcome can turn a first visit into a regular one.',
          likesCount: 8,
        ),
        CommentModel(
          id: '${id}_reply_eli',
          blogId: id,
          authorName: 'Eli Brooks',
          timeAgo: '12 min ago',
          text: 'The guidelines work best when they feel easy to find.',
          likesCount: 2,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_owen',
      blogId: id,
      authorName: 'Owen Brooks',
      timeAgo: '3 hours ago',
      text:
          'The strongest communities give members a real way to contribute, not just a place to watch.',
      likesCount: 57,
      replies: [
        CommentModel(
          id: '${id}_reply_leo',
          blogId: id,
          authorName: 'Leo James',
          timeAgo: '2 hours ago',
          text: 'Small prompts can help new members join the conversation.',
          likesCount: 3,
        ),
        CommentModel(
          id: '${id}_reply_aria',
          blogId: id,
          authorName: 'Aria Singh',
          timeAgo: '90 min ago',
          text: 'Giving people ownership makes a community feel alive.',
          likesCount: 4,
        ),
      ],
    ),
  ];
}
