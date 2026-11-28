import 'package:flutter/material.dart';

class CommentMentionDropdown extends StatelessWidget {
  const CommentMentionDropdown({
    super.key,
    required this.users,
    required this.onSelected,
  });

  final List<String> users;
  final ValueChanged<String> onSelected;

  String _initials(String name) {
    final parts = name.split(' ');
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) return const SizedBox.shrink();
    return Material(
      color: const Color(0xFF050505),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF050505),
          border: Border.all(color: const Color(0xFF1A1A1A)),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black87,
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var index = 0; index < users.length; index++) ...[
              if (index > 0) const SizedBox(height: 4),
              _MentionSuggestion(
                name: users[index],
                initials: _initials(users[index]),
                onTap: () => onSelected(users[index]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MentionSuggestion extends StatelessWidget {
  const _MentionSuggestion({
    required this.name,
    required this.initials,
    required this.onTap,
  });

  final String name;
  final String initials;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF18181B),
              border: Border.all(color: const Color(0xFF27272A)),
            ),
            child: Text(
              initials,
              style: const TextStyle(
                color: Color(0xFFB88CFF),
                fontSize: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}
