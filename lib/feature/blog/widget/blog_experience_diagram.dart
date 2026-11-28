import 'package:flutter/material.dart';

class BlogExperienceDiagram extends StatelessWidget {
  const BlogExperienceDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF141416),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF27272A)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const _DiagramNode(label: 'Designer', icon: Icons.brush_outlined),
              const Text(
                'VS',
                style: TextStyle(
                  color: Color(0xFFFFE600),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const _DiagramNode(label: 'Developer', icon: Icons.code_rounded),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Collaborative Experience Design',
            style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _DiagramNode extends StatelessWidget {
  const _DiagramNode({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, color: const Color(0xFF9D62FF), size: 28),
      const SizedBox(height: 6),
      Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
    ],
  );
}
