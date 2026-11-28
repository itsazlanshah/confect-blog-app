import 'package:confect_app/feature/topic_selection/domain/topic_model.dart';

class MockTopicsRepository {
  static List<String> userSelectedTopics = [
    'UI Design',
    'UX Design',
    'Visual Design',
  ];

  static final List<String> _initialTopics = [
    'UI Design',
    'UX Design',
    'Blog Design',
    'Visual Design',
    'Motion',
    'Graphic',
    'Typography',
    '3d',
    'Icon',
    'News',
    'Business',
    'Sports',
    'Fashion',
    'Technology',
    'Health',
    'Shoping',
    'Music',
    'Video',
    'Recipe',
    'Fun',
    'Entertenment',
    'Creative',
  ];

  static Future<List<TopicModel>> getTopics() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _initialTopics
        .asMap()
        .entries
        .map((entry) => TopicModel(id: entry.key.toString(), name: entry.value))
        .toList();
  }

  static void saveSelectedTopics(List<String> topics) {
    userSelectedTopics = List<String>.of(topics);
  }

  static List<String> getSelectedTopics() =>
      List<String>.of(userSelectedTopics);
}
