import 'package:flutter/material.dart';

import '../../../../../core/constants/app_images.dart';

class AkboriaLogoWidget extends StatelessWidget {
  const AkboriaLogoWidget({super.key, this.width});

  final double? width;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.akboriaLogo,
      width: width,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );
  }
}
