import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/confect_logo.dart';
import 'package:confect_app/core/widgets/topic_chip.dart';
import 'package:confect_app/feature/topic_selection/data/mock_topics_repository.dart';
import 'package:confect_app/feature/topic_selection/domain/topic_model.dart';
import 'package:confect_app/feature/home/presentation/home_screen.dart';

class TopicSelectionScreen extends StatefulWidget {
  const TopicSelectionScreen({super.key});

  @override
  State<TopicSelectionScreen> createState() => _TopicSelectionScreenState();
}

class _TopicSelectionScreenState extends State<TopicSelectionScreen> {
  List<TopicModel> _topics = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTopics();
  }

  Future<void> _loadTopics() async {
    final topics = await MockTopicsRepository.getTopics();
    if (!mounted) return;
    setState(() {
      _topics = topics;
      _isLoading = false;
    });
  }

  int get _selectedCount => _topics.where((topic) => topic.isSelected).length;

  void _toggleTopic(int index) {
    setState(() {
      _topics[index].isSelected = !_topics[index].isSelected;
    });
  }

  void _continue() {
    final selected = _topics
        .where((topic) => topic.isSelected)
        .map((topic) => topic.name)
        .toList();
    MockTopicsRepository.saveSelectedTopics(selected);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selectedCount > 0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const ConfectLogo(
                      size: 38,
                      strokeWidth: 6,
                      color: Color(0xFF9D62FF),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Pick Topic to Start\nReading.....',
                      style: TextStyle(
                        fontSize: 30,
                        height: 1.25,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 14,
                          children: List.generate(_topics.length, (index) {
                            final topic = _topics[index];
                            return TopicChip(
                              label: topic.name,
                              isSelected: topic.isSelected,
                              onTap: () => _toggleTopic(index),
                            );
                          }),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: hasSelection ? _continue : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9D62FF),
                            disabledBackgroundColor: const Color(0xFFD4B8FF),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Continue',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
