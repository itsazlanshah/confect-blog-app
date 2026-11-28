class MentionUserModel {
  const MentionUserModel({
    required this.id,
    required this.name,
    required this.handle,
    required this.avatarUrl,
  });

  final String id;
  final String name;
  final String handle;
  final String avatarUrl;

  factory MentionUserModel.fromJson(Map<String, dynamic> json) =>
      MentionUserModel(
        id: json['id'] as String,
        name: json['name'] as String,
        handle: json['handle'] as String,
        avatarUrl: json['avatarUrl'] as String,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'handle': handle,
    'avatarUrl': avatarUrl,
  };
}
