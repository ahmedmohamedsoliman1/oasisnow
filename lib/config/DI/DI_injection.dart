import 'package:get_it/get_it.dart';
import 'package:oasisnow/features/auth_feature/controller/auth_viewModel.dart';

final getIt = GetIt.instance;

class DepIn {
  static void setup() {
    getIt.registerLazySingleton<AuthViewModel>(() => AuthViewModel());

  }
}


