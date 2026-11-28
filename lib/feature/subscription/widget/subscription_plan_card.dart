import 'package:flutter/material.dart';

class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({
    super.key,
    required this.price,
    required this.period,
    required this.onSelected,
    this.subtitle,
  });

  final String price;
  final String period;
  final String? subtitle;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onSelected,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF3F9FC),
              foregroundColor: const Color(0xFF1F2937),
              elevation: 1,
              padding: const EdgeInsets.symmetric(vertical: 17),
              shape: const StadiumBorder(),
            ),
            child: Text(
              '$price / $period',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6E737B)),
          ),
        ],
      ],
    );
  }
}
