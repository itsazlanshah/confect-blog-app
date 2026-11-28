class TopicModel {
  final String id;
  final String name;
  bool isSelected;

  TopicModel({required this.id, required this.name, this.isSelected = false});

  TopicModel copyWith({bool? isSelected}) {
    return TopicModel(
      id: id,
      name: name,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      id: json['id'] as String,
      name: json['name'] as String,
      isSelected: json['isSelected'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isSelected': isSelected,
  };
}
