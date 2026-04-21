import 'user.dart';

enum PlanType {
  FREE,
  MONTHLY,
  ANNUALLY,
}

class Subscription {
  final int id;
  final DateTime subscriptionDateStart;
  final DateTime subscriptionDateEnd;
  final PlanType planType;
  final bool isValid;
  final User user;

  Subscription({
    required this.id,
    required this.subscriptionDateStart,
    required this.subscriptionDateEnd,
    required this.planType,
    required this.isValid,
    required this.user,
  });
}