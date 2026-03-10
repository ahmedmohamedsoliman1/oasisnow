import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oasisnow/config/DI/DI_injection.dart';
import 'package:provider/provider.dart';

import '../controller/auth_viewModel.dart';
import '../widgets/image_scrolling_section.dart';
import '../widgets/initial_auth_options.dart';
import '../widgets/sign_up_form.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({Key? key}) : super(key: key);

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Consumer<AuthViewModel>(
          builder: (context, authVM, child) {
            return Column(
              children: [
                ImageScrollingSection(upperImages: authVM.upperImages,
                downImages: authVM.downImages,),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: authVM.isSignUpMode
                        ? SignUpForm(key: const ValueKey('signup'), authVM: authVM)
                        .animate(key: const ValueKey('signup'))
                        .fadeIn(duration: 500.ms)
                        .slideX(begin: 0.1, end: 0, duration: 500.ms, curve: Curves.easeInOut)
                        : InitialAuthOptions(key: const ValueKey('options'), authVM: authVM)
                        .animate(key: const ValueKey('options'))
                        .fadeIn(duration: 500.ms)
                        .slideX(begin: -0.1, end: 0, duration: 500.ms, curve: Curves.easeInOut),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
