import 'package:confect_app/feature/subscription/domain/subscription_plan_model.dart';

class MockSubscriptionRepository {
  static const _plans = [
    SubscriptionPlanModel(id: 'monthly', name: 'month', price: 11.98),
    SubscriptionPlanModel(id: 'annual', name: 'year', price: 119.98),
  ];

  static Future<List<SubscriptionPlanModel>> getPlans() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _plans;
  }
}
