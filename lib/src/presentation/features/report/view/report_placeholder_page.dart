import 'package:flutter/material.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/theme/theme.dart';

class ReportPlaceholderPage extends StatelessWidget {
  const ReportPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: Center(
        child: Text(
          context.locale.reportPlaceholder,
          style: context.textStyle.headingSmall,
        ),
      ),
    );
  }
}
