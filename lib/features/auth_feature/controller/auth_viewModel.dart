import 'package:flutter/material.dart';
import 'package:oasisnow/core/app_images.dart';

class AuthViewModel extends ChangeNotifier{

  List<String> upperImages = [
    AppImages.up1 ,
    AppImages.up2
  ] ;

  List<String> downImages = [
    AppImages.down1 ,
    AppImages.down2
  ] ;

  bool isSignUpMode = false ;
  String? errorMessage;

  bool passwordObs = false ;
  bool rePasswordObs = false ;

  void toggleAuthMode() {
    isSignUpMode = true;
    notifyListeners();
  }

  void setErrorMessage(String? message) {
    errorMessage = message;
    notifyListeners();
  }

  void togglePasswordObs() {
    passwordObs = !passwordObs;
    notifyListeners();
  }

  void toggleRePasswordObs() {
    rePasswordObs = !rePasswordObs;
    notifyListeners();
  }
}