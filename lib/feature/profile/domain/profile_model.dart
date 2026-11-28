class ProfileModel {
  const ProfileModel({
    required this.name,
    required this.handle,
    required this.bio,
    required this.avatarUrl,
    required this.followers,
    required this.following,
    required this.posts,
  });

  final String name;
  final String handle;
  final String bio;
  final String avatarUrl;
  final int followers;
  final int following;
  final int posts;

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    name: json['name'] as String,
    handle: json['handle'] as String,
    bio: json['bio'] as String,
    avatarUrl: json['avatarUrl'] as String,
    followers: json['followers'] as int,
    following: json['following'] as int,
    posts: json['posts'] as int,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'handle': handle,
    'bio': bio,
    'avatarUrl': avatarUrl,
    'followers': followers,
    'following': following,
    'posts': posts,
  };
}
