import 'package:flutter/material.dart';

class FeedCommentCount extends StatelessWidget {
  const FeedCommentCount({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Icon(
        Icons.mode_comment_outlined,
        size: 15,
        color: Color(0xFF9E9E9E),
      ),
      const SizedBox(width: 5),
      Text(
        '$count',
        style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
      ),
    ],
  );
}
