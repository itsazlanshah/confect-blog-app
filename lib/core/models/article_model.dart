class ArticleModel {
  ArticleModel({
    required this.id,
    required this.title,
    required this.authorName,
    required this.date,
    required this.topic,
    required this.readTimeMinutes,
    this.subHeading,
    this.snippet,
    this.quote,
    this.isBookmarked = false,
    this.isLiked = false,
    this.likesCount = 4200,
    this.shareCount = 20,
    this.paragraphs,
    this.isTrending = false,
  });

  final String id;
  final String title;
  final String authorName;
  final String date;
  final String topic;
  final String? subHeading;
  final String? snippet;
  final String? quote;
  final int readTimeMinutes;
  bool isBookmarked;
  bool isLiked;
  int? likesCount;
  final int? shareCount;
  final List<String>? paragraphs;
  final bool isTrending;

  void toggleBookmark() {
    isBookmarked = !isBookmarked;
  }

  void toggleLike() {
    isLiked = !isLiked;
    likesCount = (likesCount ?? 4200) + (isLiked ? 1 : -1);
  }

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

  ArticleModel copyWith({bool? isBookmarked, bool? isLiked, int? likesCount}) =>
      ArticleModel(
        id: id,
        title: title,
        authorName: authorName,
        date: date,
        topic: topic,
        subHeading: subHeading,
        snippet: snippet,
        quote: quote,
        readTimeMinutes: readTimeMinutes,
        isBookmarked: isBookmarked ?? this.isBookmarked,
        isLiked: isLiked ?? this.isLiked,
        likesCount: likesCount ?? this.likesCount,
        shareCount: shareCount,
        paragraphs: paragraphs,
        isTrending: isTrending,
      );

  factory ArticleModel.fromJson(Map<String, dynamic> json) => ArticleModel(
    id: json['id'] as String,
    title: json['title'] as String,
    authorName: json['authorName'] as String,
    date: json['date'] as String,
    topic: json['topic'] as String,
    subHeading: json['subHeading'] as String? ?? json['subtitle'] as String?,
    snippet: json['snippet'] as String?,
    quote: json['quote'] as String?,
    readTimeMinutes: json['readTimeMinutes'] as int,
    isBookmarked: json['isBookmarked'] as bool? ?? false,
    isLiked: json['isLiked'] as bool? ?? false,
    likesCount: json['likesCount'] as int? ?? 4200,
    shareCount: json['shareCount'] as int? ?? 20,
    paragraphs: (json['paragraphs'] as List<dynamic>?)?.cast<String>(),
    isTrending: json['isTrending'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'authorName': authorName,
    'date': date,
    'topic': topic,
    'subHeading': subHeading,
    'snippet': snippet,
    'quote': quote,
    'readTimeMinutes': readTimeMinutes,
    'isBookmarked': isBookmarked,
    'isLiked': isLiked,
    'likesCount': likesCount,
    'shareCount': shareCount,
    'paragraphs': paragraphs,
    'isTrending': isTrending,
  };
}
