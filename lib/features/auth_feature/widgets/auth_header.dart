import 'package:flutter/material.dart';
import 'package:oasisnow/core/app_colors.dart';
import 'package:oasisnow/core/app_strings.dart';
import 'package:oasisnow/widgets/custom_text.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (Rect bounds) {
            return LinearGradient(
              colors: [AppColors.primaryFGradiant, AppColors.primarySGradiant],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds);
          },
          child: customText(
              text: AppStrings.welcomeToOasisNow,
              weight: FontWeight.bold,
              size: 20,
              align: TextAlign.center),
        ),
        const SizedBox(height: 10),
        customText(
            text: AppStrings.theBestCooking,
            weight: FontWeight.w400,
            size: 12,
            align: TextAlign.center,
            color: AppColors.whiteColor.withOpacity(0.7)),
      ],
    );
  }
}