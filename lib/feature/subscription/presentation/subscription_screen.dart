import 'package:flutter/material.dart';
import 'package:confect_app/core/widgets/app_back_button.dart';
import 'package:confect_app/core/widgets/app_floating_notification.dart';
import 'package:confect_app/feature/subscription/data/mock_subscription_repository.dart';
import 'package:confect_app/feature/subscription/domain/subscription_plan_model.dart';
import 'package:confect_app/feature/subscription/widget/subscription_offer_content.dart';
import 'package:confect_app/feature/topic_selection/presentation/topic_selection_screen.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  void _continue(BuildContext context, String message) {
    AppFloatingNotification.show(
      context,
      message: message,
      icon: Icons.info_outline_rounded,
    );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const TopicSelectionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            children: [
              Row(
                children: [
                  const AppBackButton(),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Subscriptions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        _continue(context, 'You can subscribe anytime.'),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Color(0xFF9D62FF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: FutureBuilder<List<SubscriptionPlanModel>>(
                  future: MockSubscriptionRepository.getPlans(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Center(
                        child: Text('Unable to load subscription plans.'),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return SubscriptionOfferContent(
                      plans: snapshot.data!,
                      onSelected: (plan) => _continue(
                        context,
                        '${plan.name == 'month' ? 'Monthly' : 'Annual'} plan selected.',
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
