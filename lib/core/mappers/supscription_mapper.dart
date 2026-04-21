

import 'package:flutter_project_managerment/core/mappers/user_mapper.dart';
import 'package:flutter_project_managerment/data/subsription/supscription_model.dart';

import '../entity/subscription.dart';

class SubscriptionMapper {
  static Subscription toEntity(SubscriptionModel model) {
    return Subscription(
      id: model.id,
      subscriptionDateStart: model.subscriptionDateStart,
      subscriptionDateEnd: model.subscriptionDateEnd,
      planType: model.planType,
      isValid: model.isValid,

      user: UserMapper.toEntity(model.user)

    );
  }
}