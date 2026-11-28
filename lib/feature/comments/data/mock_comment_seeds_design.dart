import 'package:confect_app/feature/comments/domain/comment_model.dart';

class MockDesignCommentSeeds {
  static List<CommentModel> forBlog(String id) =>
      id == 'art_2' || id == 'article_002' ? _business(id) : _visual(id);

  static List<CommentModel> _business(String id) => [
    CommentModel(
      id: '${id}_comment_sara',
      blogId: id,
      authorName: 'Sara Jenkins',
      timeAgo: '35 min ago',
      text:
          'A consistent brand voice makes even a short product description feel recognizable. Great reminder that design and copy need to work together.',
      likesCount: 86,
      replies: [
        CommentModel(
          id: '${id}_reply_marcus',
          blogId: id,
          authorName: 'Marcus Bell',
          timeAgo: '30 min ago',
          text: 'Yes, consistency across the whole journey builds trust.',
          likesCount: 6,
        ),
        CommentModel(
          id: '${id}_reply_ana',
          blogId: id,
          authorName: 'Ana Costa',
          timeAgo: '25 min ago',
          text: 'Voice guidelines help our designers and writers stay aligned.',
          likesCount: 2,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_alex',
      blogId: id,
      authorName: 'Alex Rivera',
      timeAgo: '2 hours ago',
      text:
          'Copywriting is often treated as a final polish, but the right words can clarify the whole value proposition from the start.',
      likesCount: 51,
      replies: [
        CommentModel(
          id: '${id}_reply_jo',
          blogId: id,
          authorName: 'Jo Williams',
          timeAgo: '1 hour ago',
          text: 'It is much easier to design once the message is clear.',
          likesCount: 3,
        ),
        CommentModel(
          id: '${id}_reply_ivy',
          blogId: id,
          authorName: 'Ivy Chen',
          timeAgo: '50 min ago',
          text: 'Exactly, words are part of the product experience.',
          likesCount: 4,
        ),
      ],
    ),
  ];

  static List<CommentModel> _visual(String id) => [
    CommentModel(
      id: '${id}_comment_daniel',
      blogId: id,
      authorName: 'Daniel Vance',
      timeAgo: '18 min ago',
      text:
          'Negative space is doing so much work here. Giving each element room to breathe makes the composition feel instantly clearer.',
      likesCount: 93,
      replies: [
        CommentModel(
          id: '${id}_reply_tomas',
          blogId: id,
          authorName: 'Tomas Reed',
          timeAgo: '12 min ago',
          text: 'Restraint can make the important details stand out.',
          likesCount: 7,
        ),
        CommentModel(
          id: '${id}_reply_zoe',
          blogId: id,
          authorName: 'Zoe Kim',
          timeAgo: '9 min ago',
          text: 'The spacing feels intentional rather than empty.',
          likesCount: 2,
        ),
      ],
    ),
    CommentModel(
      id: '${id}_comment_elena',
      blogId: id,
      authorName: 'Elena Rostova',
      timeAgo: '5 hours ago',
      text:
          'That typographic rhythm point is spot on. Consistent spacing between headings and body copy makes long pages much easier to scan.',
      likesCount: 64,
      replies: [
        CommentModel(
          id: '${id}_reply_ella',
          blogId: id,
          authorName: 'Ella Moore',
          timeAgo: '4 hours ago',
          text: 'A predictable rhythm is especially helpful on mobile.',
          likesCount: 5,
        ),
        CommentModel(
          id: '${id}_reply_kai',
          blogId: id,
          authorName: 'Kai Novak',
          timeAgo: '3 hours ago',
          text: 'Line length and spacing work together here.',
          likesCount: 1,
        ),
      ],
    ),
  ];
}
