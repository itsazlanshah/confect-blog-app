import 'package:flutter/material.dart';

class CommentInput extends StatelessWidget {
  const CommentInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.hintText = 'Write your comment',
    this.borderless = false,
    this.focusNode,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final String hintText;
  final bool borderless;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        10,
        16,
        12 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              minLines: 1,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: Color(0xFF71717A)),
                filled: !borderless,
                fillColor: const Color(0xFF1A1A1D),
                isDense: borderless,
                contentPadding: borderless
                    ? const EdgeInsets.symmetric(vertical: 12)
                    : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: borderless
                    ? InputBorder.none
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
              ),
              onSubmitted: (_) => onSend(),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onSend,
            icon: Transform.rotate(
              angle: -.78,
              child: const Icon(Icons.send_rounded, color: Color(0xFFA1A1AA)),
            ),
          ),
        ],
      ),
    );
  }
}
