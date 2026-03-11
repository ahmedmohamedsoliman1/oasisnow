import 'package:flutter/material.dart';
import 'package:oasisnow/config/extensions/size_extension.dart';
import 'package:oasisnow/core/app_strings.dart';

import '../../../core/app_colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';
import '../controller/auth_viewModel.dart';
import 'auth_header.dart';
import 'package:email_validator/email_validator.dart';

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
          const AuthHeader(),
          const SizedBox(height: 20),
          SizedBox(
            height: context.screenHeight * 0.22,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTextField(AppStrings.email, _emailController),
                const SizedBox(height: 10),
                _buildTextField(AppStrings.password, _passController,
                    isPassword: true , obscure: widget.authVM.passwordObs ,
                onTap: (){
                  widget.authVM.togglePasswordObs();
                }),
                const SizedBox(height: 10),
                _buildTextField(AppStrings.rePassword, _rePassController,
                    isPassword: true , obscure: widget.authVM.rePasswordObs ,
                onTap: (){
                  widget.authVM.toggleRePasswordObs();
                }),
              ],
            ),
          ),
          const SizedBox(height: 20),
          customButton(
            onTap: () {
              if(_passController.text.trim().isEmpty || _rePassController.text.trim().isEmpty ||
              _emailController.text.trim().isEmpty){
                widget.authVM.setErrorMessage("Please fill all fields.");
              }
              else if (_passController.text != _rePassController.text) {
                widget.authVM.setErrorMessage("Passwords did not match, try again.");
              }
              else if(!EmailValidator.validate(_emailController.text)){
                widget.authVM.setErrorMessage("Please enter a valid email.");
              }else {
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

  Widget _buildTextField(String hint, TextEditingController controller, {bool isPassword = false , bool obscure = false ,
  VoidCallback? onTap}) {
    return TextField(
      controller: controller,
      obscureText: isPassword && obscure,
      style: TextStyle(color: AppColors.whiteColor),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        suffixIcon: isPassword ? InkWell(
          onTap: isPassword ? onTap : null,
          child: Icon(obscure ? Icons.visibility_off : Icons.visibility,
            color: AppColors.darkWhite.withOpacity(0.6),
          size: 18,),
        ) : null,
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
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
    );
  }
}