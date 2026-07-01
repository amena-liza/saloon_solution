import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../domain/entities/home_entity.dart';
import '../../../core/theme/theme.dart';
import 'check_in_slider.dart';

class HomeTerritoryCard extends StatelessWidget {
  const HomeTerritoryCard({
    super.key,
    required this.territory,
    required this.onTap,
  });

  final String territory;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    return _HomeCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.locale.homeTerritoryLabel,
                  style: context.textStyle.bodyMedium.copyWith(
                    fontSize: 12,
                    color: context.color.text.secondary,
                  ),
                ),
                Gap(context.spacing.s4),
                Text(
                  territory,
                  style: context.textStyle.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: homeColors.cardBorder),
        ],
      ),
    );
  }
}

class HomeCashBalanceCard extends StatelessWidget {
  const HomeCashBalanceCard({super.key, required this.cashBalance});

  final CashBalance cashBalance;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    return _HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  locale.homeCurrentCash,
                  style: context.textStyle.bodyMedium.copyWith(
                    fontSize: 12,
                    color: context.color.text.secondary,
                  ),
                ),
              ),
              Text(
                context.formatPercent(cashBalance.progressFraction),
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: context.color.text.secondary,
                ),
              ),
            ],
          ),
          Gap(context.spacing.s8),
          Text(
            context.formatCurrencyWithSymbol(cashBalance.current),
            style: context.textStyle.headingMedium.copyWith(
              color: homeColors.cashAmount,
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
          Gap(context.spacing.s12),
          ClipRRect(
            borderRadius: BorderRadius.circular(context.radius.r4),
            child: LinearProgressIndicator(
              value: cashBalance.progressFraction,
              minHeight: 6,
              backgroundColor: homeColors.progressTrack,
              color: context.color.primary,
            ),
          ),
          Gap(context.spacing.s8),
          Row(
            children: [
              Expanded(
                child: Text(
                  locale.homeCashLimit(
                    context.formatCurrency(
                      cashBalance.limit,
                      includeSuffix: false,
                    ),
                  ),
                  style: context.textStyle.bodyMedium.copyWith(
                    fontSize: 12,
                    color: context.color.text.secondary,
                  ),
                ),
              ),
              Text(
                locale.homeCashRemaining(
                  context.formatCurrency(
                    cashBalance.remaining,
                    includeSuffix: false,
                  ),
                ),
                style: context.textStyle.bodyMedium.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: context.color.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HomeCheckInSection extends StatelessWidget {
  const HomeCheckInSection({
    super.key,
    required this.isCheckedIn,
    required this.isLoading,
    required this.onCheckInComplete,
    required this.onLogoutTap,
  });

  final bool isCheckedIn;
  final bool isLoading;
  final VoidCallback onCheckInComplete;
  final VoidCallback onLogoutTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: CheckInSlider(
        isCheckedIn: isCheckedIn,
        isLoading: isLoading,
        label: context.locale.homeCheckIn,
        onCheckInComplete: onCheckInComplete,
        onLogoutTap: onLogoutTap,
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: Material(
        color: homeColors.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.radius.r12),
          side: BorderSide(color: homeColors.cardBorder),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(context.radius.r12),
          child: Padding(
            padding: EdgeInsets.all(context.spacing.s16),
            child: child,
          ),
        ),
      ),
    );
  }
}
