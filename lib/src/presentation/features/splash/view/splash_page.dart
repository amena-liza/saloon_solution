import 'package:flutter/material.dart';

import '../../../../core/constants/app_images.dart';
import '../../../core/theme/theme.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  /// Horizontal logo width sampled from the composed splash reference.
  static const _logoWidthFactor = 0.58;

  /// Vertical logo position sampled from the composed splash reference.
  static const _logoAlignment = Alignment(0, 0);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final logoWidth = screenWidth * _logoWidthFactor;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: DecoratedBox(
        decoration: BoxDecoration(
          color: context.color.scaffoldBackground,
          image: const DecorationImage(
            image: AssetImage(AppImages.splashBackground),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: Align(
          alignment: _logoAlignment,
          child: Image.asset(
            AppImages.akboriaLogo,
            width: logoWidth,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}
