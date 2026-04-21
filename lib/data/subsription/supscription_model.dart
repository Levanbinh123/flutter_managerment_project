
import 'package:flutter_project_managerment/core/entity/subscription.dart';
import 'package:flutter_project_managerment/data/user/user_model.dart';

class SubscriptionModel {
  final int id;
  final DateTime subscriptionDateStart;
  final DateTime subscriptionDateEnd;
  final PlanType planType;
  final bool isValid;
  final UserModel user;

  SubscriptionModel({
    required this.id,
    required this.subscriptionDateStart,
    required this.subscriptionDateEnd,
    required this.planType,
    required this.isValid,
    required this.user,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'] ?? 0,

      subscriptionDateStart: json['subscriptionDateStart'] != null
          ? DateTime.tryParse(json['subscriptionDateStart']) ?? DateTime.now()
          : DateTime.now(),

      subscriptionDateEnd: json['subscriptionDateEnd'] != null
          ? DateTime.tryParse(json['subscriptionDateEnd']) ?? DateTime.now()
          : DateTime.now(),

      planType: _mapPlanType(json['planType']),

      isValid: json['isValid'] ?? false,

      user: UserModel.fromJson(json['user'])

    );
  }

  ///  convert JSON → enum
  static PlanType _mapPlanType(dynamic value) {
    if (value == null) return PlanType.FREE;

    // nếu backend trả string
    if (value is String) {
      return PlanType.values.firstWhere(
            (e) => e.name.toUpperCase() == value.toUpperCase(),
        orElse: () => PlanType.FREE,
      );
    }

    // nếu backend trả int
    if (value is int) {
      return PlanType.values[value];
    }

    return PlanType.FREE;
  }

}