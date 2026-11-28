class CommentModel {
  CommentModel({
    required this.id,
    required this.blogId,
    required this.authorName,
    required this.timeAgo,
    required this.text,
    this.likesCount = 0,
    this.isLiked = false,
    List<CommentModel> replies = const [],
  }) : replies = List.of(replies);

  final String id;
  final String blogId;
  final String authorName;
  final String timeAgo;
  final String text;
  int likesCount;
  bool isLiked;
  final List<CommentModel> replies;

  int get repliesCount => replies.length;

  String get authorInitials {
    final parts = authorName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
    id: json['id'] as String,
    blogId: json['blogId'] as String,
    authorName: json['authorName'] as String,
    timeAgo: json['timeAgo'] as String,
    text: json['text'] as String,
    likesCount: json['likesCount'] as int? ?? 0,
    isLiked: json['isLiked'] as bool? ?? false,
    replies: (json['replies'] as List<dynamic>? ?? const [])
        .map((item) => CommentModel.fromJson(item as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'blogId': blogId,
    'authorName': authorName,
    'timeAgo': timeAgo,
    'text': text,
    'likesCount': likesCount,
    'isLiked': isLiked,
    'repliesCount': repliesCount,
    'replies': replies.map((reply) => reply.toJson()).toList(),
  };
}
