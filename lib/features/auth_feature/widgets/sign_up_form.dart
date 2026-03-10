import 'package:flutter/material.dart';
import 'package:oasisnow/core/app_strings.dart';

import '../../../core/app_colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';
import '../controller/auth_viewModel.dart';

class SignUpForm extends StatefulWidget {
  final AuthViewModel authVM;
  const SignUpForm({super.key, required this.authVM});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _rePassController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    _rePassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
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
          _buildTextField(AppStrings.email, _emailController),
          const SizedBox(height: 16),
          _buildTextField(AppStrings.password, _passController, isPassword: true),
          const SizedBox(height: 16),
          _buildTextField(AppStrings.rePassword, _rePassController, isPassword: true),
          const SizedBox(height: 20),
          customButton(
            onTap: () {
              if (_passController.text != _rePassController.text) {
                widget.authVM.setErrorMessage("Passwords did not match, try again.");
              } else {
                widget.authVM.setErrorMessage(null);
              }
            },
            gradient: LinearGradient(colors: [
              AppColors.primaryFGradiant ,
              AppColors.primarySGradiant
            ]),
            child: customText(
                text: AppStrings.signUp ,
                weight: FontWeight.bold , size: 14 , align: TextAlign.center , color: AppColors.bkColor)
          ),
          const SizedBox(height: 10),
          if (widget.authVM.errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: customText(
                  text: widget.authVM.errorMessage! ,
                  weight: FontWeight.bold , size: 12 , align: TextAlign.center , color: Colors.red),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: TextStyle(color: AppColors.whiteColor),
      decoration: InputDecoration(
        suffixIcon: isPassword ? Icon(Icons.visibility , color: AppColors.darkWhite.withOpacity(0.6),
        size: 18,) : null,
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.whiteColor ,fontSize: 12 , fontFamily: "Satoshi Variable",
            fontWeight: FontWeight.w700 ),
        filled: true,
        fillColor: AppColors.offWhite,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.whiteColor.withOpacity(0.4), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.whiteColor, width: 1.5), // ممكن تخليه أفتح شوية
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
    );
  }
}