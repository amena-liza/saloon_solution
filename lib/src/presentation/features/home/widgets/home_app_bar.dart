import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.color.scaffoldBackground,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.menu, color: context.color.primary),
        onPressed: () {},
      ),
      actions: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: Icon(
                Icons.notifications_outlined,
                color: context.color.primary,
              ),
              onPressed: () {},
            ),
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: context.color.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(right: context.spacing.s12),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: context.color.primary.withValues(alpha: 0.15),
            child: Icon(
              Icons.person,
              color: context.color.primary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}
