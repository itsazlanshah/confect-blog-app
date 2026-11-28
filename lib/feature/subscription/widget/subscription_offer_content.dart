import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/confect_logo.dart';
import 'package:confect_app/feature/subscription/domain/subscription_plan_model.dart';
import 'package:confect_app/feature/subscription/widget/subscription_plan_card.dart';

class SubscriptionOfferContent extends StatelessWidget {
  const SubscriptionOfferContent({
    super.key,
    required this.plans,
    required this.onSelected,
  });

  final List<SubscriptionPlanModel> plans;
  final ValueChanged<SubscriptionPlanModel> onSelected;

  @override
  Widget build(BuildContext context) {
    final monthly = plans.firstWhere((plan) => plan.id == 'monthly');
    final annual = plans.firstWhere((plan) => plan.id == 'annual');
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 18),
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              color: Color(0xFF9E67F6),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const ConfectLogo(
              size: 40,
              strokeWidth: 6.5,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Be Our Premium Member',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Cancel at any time, effective at the end of the payment period.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF6E737B)),
          ),
          const SizedBox(height: 24),
          const Text(
            'By selecting the monthly or annual subscription button below, '
            'you agree to start your subscription immediately. You may '
            'withdraw from the contract or request a refund. You can cancel '
            'at any time. No refunds or credits will be given for a partial '
            'month or year.',
            style: TextStyle(
              fontSize: 11.5,
              height: 1.45,
              color: Color(0xFF5A6068),
            ),
          ),
          const SizedBox(height: 24),
          SubscriptionPlanCard(
            price: '\$${monthly.price.toStringAsFixed(2)}',
            period: monthly.name,
            onSelected: () => onSelected(monthly),
          ),
          const SizedBox(height: 14),
          SubscriptionPlanCard(
            price: '\$${annual.price.toStringAsFixed(2)}',
            period: annual.name,
            subtitle: '(12 months at \$10.00/month, Save over 15%)',
            onSelected: () => onSelected(annual),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
