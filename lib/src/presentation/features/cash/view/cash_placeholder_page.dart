import 'package:flutter/material.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/theme/theme.dart';

class CashPlaceholderPage extends StatelessWidget {
  const CashPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: Center(
        child: Text(
          context.locale.cashPlaceholder,
          style: context.textStyle.headingSmall,
        ),
      ),
    );
  }
}
