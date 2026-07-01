import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/home_entity.dart';
import '../../../core/theme/theme.dart';

class HomeAiInsightCard extends StatelessWidget {
  const HomeAiInsightCard({super.key, required this.insight});

  final AiInsight insight;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    final body = switch (insight.messageKey) {
      'homeAiInsightBody' => locale.homeAiInsightBody,
      _ => insight.messageKey,
    };

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: homeColors.aiInsightBackground,
          borderRadius: BorderRadius.circular(context.radius.r12),
          border: Border.all(color: homeColors.aiInsightBorder),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.s12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: homeColors.aiInsightIconBackground,
                  borderRadius: BorderRadius.circular(context.radius.r6),
                ),
                child: Padding(
                  padding: EdgeInsets.all(context.spacing.s8),
                  child: Icon(
                    Icons.auto_awesome,
                    size: 18,
                    color: context.color.primary,
                  ),
                ),
              ),
              Gap(context.spacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locale.homeAiInsight,
                      style: context.textStyle.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    Gap(context.spacing.s4),
                    Text(
                      body,
                      style: context.textStyle.bodyMedium.copyWith(
                        fontSize: 12,
                        color: context.color.text.secondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeOptimizedRouteCard extends StatelessWidget {
  const HomeOptimizedRouteCard({
    super.key,
    required this.route,
    required this.onStartRoute,
  });

  final OptimizedRoute route;
  final VoidCallback onStartRoute;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: homeColors.cardBackground,
          borderRadius: BorderRadius.circular(context.radius.r12),
          border: Border.all(color: homeColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: homeColors.cardShadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.route, color: context.color.primary, size: 22),
                  Gap(context.spacing.s8),
                  Expanded(
                    child: Text(
                      locale.homeAiOptimizedRoute,
                      style: context.textStyle.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(context.spacing.s8),
              Text(
                locale.homeRouteSubtitle(route.area),
                style: context.textStyle.bodyMedium.copyWith(
                  fontSize: 12,
                  color: context.color.text.secondary,
                ),
              ),
              Gap(context.spacing.s4),
              Text(
                locale.homeRouteDistanceTime(
                  context.formatCount(route.distanceSavedKm),
                  context.formatCount(route.hoursRemaining),
                ),
                style: context.textStyle.bodyMedium.copyWith(
                  fontSize: 11,
                  color: context.color.text.secondary,
                ),
              ),
              Gap(context.spacing.s16),
              _RouteStepper(stops: route.stops),
              Gap(context.spacing.s16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onStartRoute,
                  style: FilledButton.styleFrom(
                    backgroundColor: context.color.primary,
                    foregroundColor: context.color.onPrimary,
                    padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.radius.r12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        locale.homeStartRoute,
                        style: context.textStyle.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: context.color.onPrimary,
                        ),
                      ),
                      Gap(context.spacing.s4),
                      Icon(
                        Icons.chevron_right,
                        color: context.color.onPrimary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RouteStepper extends StatelessWidget {
  const _RouteStepper({required this.stops});

  final List<RouteStop> stops;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < stops.length; i++) ...[
            if (i > 0)
              Padding(
                padding: EdgeInsets.only(top: context.spacing.s16),
                child: Container(
                  width: 20,
                  height: 2,
                  color: homeColors.routeStepperLine,
                ),
              ),
            _RouteStopNode(stop: stops[i]),
          ],
        ],
      ),
    );
  }
}

class _RouteStopNode extends StatelessWidget {
  const _RouteStopNode({required this.stop});

  final RouteStop stop;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    final Color bgColor;
    final Widget child;

    switch (stop.status) {
      case RouteStopStatus.completed:
        bgColor = homeColors.routeStepperCompleted;
        child = Icon(Icons.check, size: 14, color: context.color.onPrimary);
      case RouteStopStatus.current:
        bgColor = homeColors.routeStepperCurrent;
        child = Text(
          context.formatCount(stop.stepNumber ?? 1),
          style: context.textStyle.bodyMedium.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: context.color.onPrimary,
          ),
        );
      case RouteStopStatus.upcoming:
        bgColor = homeColors.routeStepperUpcoming;
        child = Text(
          context.formatCount(stop.stepNumber ?? 0),
          style: context.textStyle.bodyMedium.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: context.color.text.primary,
          ),
        );
      case RouteStopStatus.end:
        bgColor = homeColors.routeStepperUpcoming;
        child = Icon(
          Icons.schedule,
          size: 14,
          color: context.color.text.primary,
        );
    }

    return SizedBox(
      width: 64,
      child: Column(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: SizedBox(
              width: 28,
              height: 28,
              child: Center(child: child),
            ),
          ),
          if (stop.name.isNotEmpty) ...[
            Gap(context.spacing.s4),
            Text(
              stop.name,
              style: context.textStyle.bodyMedium.copyWith(fontSize: 9),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}
