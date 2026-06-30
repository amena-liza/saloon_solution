import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';

class ShopAppBarBackButton extends StatelessWidget {
  const ShopAppBarBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: context.spacing.s8),
      child: Material(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(context.radius.r6),
        child: InkWell(
          onTap: () {
            if (context.canPop()) {
              context.pop();
            }
          },
          borderRadius: BorderRadius.circular(context.radius.r6),
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(
              Icons.chevron_left,
              color: context.color.primary,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}

class ShopAddPillButton extends StatelessWidget {
  const ShopAddPillButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: context.spacing.s12),
      child: Material(
        color: context.color.primary,
        borderRadius: BorderRadius.circular(context.radius.r16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(context.radius.r16),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.s8,
              vertical: context.spacing.s6,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add, color: context.color.onPrimary, size: 16),
                Gap(context.spacing.s4),
                Flexible(
                  child: Text(
                    label,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.onPrimary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.visible,
                    softWrap: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
