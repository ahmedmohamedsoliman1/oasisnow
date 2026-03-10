import 'package:flutter/material.dart';
import 'package:oasisnow/config/DI/DI_injection.dart';
import 'package:oasisnow/config/theming/theme.dart';
import 'package:oasisnow/features/auth_feature/controller/auth_viewModel.dart';
import 'package:provider/provider.dart';

import 'config/routing/routing.dart';
import 'core/app_routes.dart';

void main() {
  DepIn.setup();
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthViewModel>(create: (context)=>getIt())
      ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheming.darkTheme,
      debugShowCheckedModeBanner: false,
      locale: const Locale("en"),
      initialRoute: AppRoutes.auth,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
