import 'package:flutter/material.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/theme/theme.dart';
import '../widgets/shop_app_bar.dart';

// TODO: Damage Entry screen — no reference provided yet
class DamageEntryPlaceholderPage extends StatelessWidget {
  const DamageEntryPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        centerTitle: true,
        title: Text(
          context.locale.checkInDamageDeduction,
          style: context.textStyle.headingSmall.copyWith(
            color: context.color.primary,
          ),
        ),
      ),
      body: Center(
        child: Text(
          context.locale.damageEntryTodo,
          style: context.textStyle.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
