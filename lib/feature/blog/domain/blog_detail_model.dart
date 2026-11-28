class BlogDetailModel {
  const BlogDetailModel({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.likes,
    required this.comments,
  });

  final String id;
  final String title;
  final List<String> body;
  final String imageUrl;
  final int likes;
  final int comments;

  factory BlogDetailModel.fromJson(Map<String, dynamic> json) =>
      BlogDetailModel(
        id: json['id'] as String,
        title: json['title'] as String,
        body: (json['body'] as List<dynamic>).cast<String>(),
        imageUrl: json['imageUrl'] as String,
        likes: json['likes'] as int,
        comments: json['comments'] as int,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': body,
    'imageUrl': imageUrl,
    'likes': likes,
    'comments': comments,
  };
}
