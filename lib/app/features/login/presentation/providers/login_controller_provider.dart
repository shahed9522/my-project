import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_project/app/features/login/presentation/login_controller.dart';
import 'package:my_project/app/features/login/presentation/ui/login_ui_state.dart';

final loginControllerProvider = NotifierProvider<LoginController, LoginUiState>(() {
  return LoginController();
});
