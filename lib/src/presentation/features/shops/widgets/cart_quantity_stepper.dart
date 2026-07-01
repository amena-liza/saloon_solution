import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/theme/theme.dart';

class CartQuantityStepper extends StatelessWidget {
  const CartQuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
    required this.onRemove,
    this.compact = false,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onRemove;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final btnSize = compact ? 24.0 : 28.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepButton(
          icon: Icons.remove,
          size: btnSize,
          onTap: onDecrement,
        ),
        Gap(context.spacing.s6),
        Text(
          '$quantity',
          style: context.textStyle.bodyMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: context.color.primary,
          ),
        ),
        Gap(context.spacing.s6),
        _StepButton(
          icon: Icons.add,
          size: btnSize,
          onTap: onIncrement,
        ),
        Gap(context.spacing.s4),
        IconButton(
          onPressed: onRemove,
          icon: Icon(Icons.delete_outline, color: context.color.primary),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          iconSize: compact ? 18 : 20,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.size,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.radius.r4),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          border: Border.all(color: context.color.border),
          borderRadius: BorderRadius.circular(context.radius.r4),
          color: const Color(0xFFFFEBEE),
        ),
        child: Icon(icon, size: size * 0.5),
      ),
    );
  }
}

class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const dashWidth = 6.0;
        const dashSpace = 4.0;
        final dashCount =
            (constraints.maxWidth / (dashWidth + dashSpace)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color ?? context.color.border,
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
