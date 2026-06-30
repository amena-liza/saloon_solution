import 'package:flutter/material.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../core/theme/theme.dart';

Color shopTagDotColor(BuildContext context, ShopTag tag) {
  final colors = context.color.shop;
  return switch (tag) {
    ShopTag.regular => colors.tagDotGreen,
    ShopTag.risky || ShopTag.closed || ShopTag.riskyEnvironment =>
      colors.tagDotRed,
    ShopTag.slowPayment ||
    ShopTag.newCustomer ||
    ShopTag.highValue ||
    ShopTag.longBreak =>
      colors.tagDotOrange,
  };
}

Color shopVisitStatusColor(BuildContext context, ShopVisitStatus status) {
  final colors = context.color.shop;
  return switch (status) {
    ShopVisitStatus.visitCompleted => colors.visitStatusGreen,
    ShopVisitStatus.active || ShopVisitStatus.closed => colors.visitStatusRed,
    ShopVisitStatus.inactive => colors.visitStatusYellow,
    ShopVisitStatus.onboarding => colors.visitStatusPurple,
  };
}
