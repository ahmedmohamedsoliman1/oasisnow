import 'package:flutter/material.dart';
import 'package:oasisnow/core/app_colors.dart';
import 'package:oasisnow/core/app_images.dart';
import 'package:oasisnow/core/app_strings.dart';
import 'package:oasisnow/widgets/custom_text.dart';

import '../../../widgets/custom_button.dart';
import '../controller/auth_viewModel.dart';

class InitialAuthOptions extends StatelessWidget {
  final AuthViewModel authVM;

  const InitialAuthOptions({super.key, required this.authVM});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
                text: AppStrings.welcomeToOasisNow ,
                weight: FontWeight.bold , size: 20 , align: TextAlign.center)
          ),
          const SizedBox(height: 10),
          customText(
              text: AppStrings.theBestCooking ,
              weight: FontWeight.w400 , size: 12 , align: TextAlign.center ,
          color: AppColors.whiteColor.withOpacity(0.7)),
          const SizedBox(height: 25),
          customButton(
            onTap: () {},
            border: BorderSide(color: AppColors.whiteColor.withOpacity(0.4)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  const Image(image: AssetImage(AppImages.apple) , width: 16 , height: 16, fit: BoxFit.fill,),
                  Expanded(child: customText(
                      text: AppStrings.continueWithApple ,
                      weight: FontWeight.bold , size: 14 , align: TextAlign.center))
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          customButton(
            onTap: () {},
            border: BorderSide(color: AppColors.whiteColor.withOpacity(0.4)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  const Image(image: AssetImage(AppImages.google) , width: 16 , height: 16, fit: BoxFit.fill,),
                  Expanded(child: customText(
                      text: AppStrings.continueWithGoogle ,
                      weight: FontWeight.bold , size: 14 , align: TextAlign.center))
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 2,
                  color: AppColors.darkWhite.withOpacity(0.7),
                ),
              ) ,
              const SizedBox(width: 10,),
              customText(
                  text: "Or" ,
                  weight: FontWeight.bold , size: 9 , align: TextAlign.center , color: AppColors.lightWhite) ,
              const SizedBox(width: 10,),
              Expanded(
                child: Container(
                  height: 2,
                  color: AppColors.darkWhite.withOpacity(0.7),
                  width: 100,
                ),
              ) ,
      
            ],
          ),
          const SizedBox(height: 20),
          customButton(
            onTap: () => authVM.toggleAuthMode(),
            backgroundColor: AppColors.offWhite,
            child: customText(
                text: AppStrings.continueWithOasis ,
                weight: FontWeight.bold , size: 14 , align: TextAlign.center)
          ),
      
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customText(
                  text: AppStrings.alreadyHaveAccount ,
                  weight: FontWeight.bold , size: 12 , align: TextAlign.center , color: AppColors.lightWhite) ,
              const SizedBox(width: 3,),
              customText(
                  text: AppStrings.login ,
                  weight: FontWeight.bold , size: 12 , align: TextAlign.center , color: AppColors.primaryFGradiant)
            ],
          )
        ],
      ),
    );
  }
}