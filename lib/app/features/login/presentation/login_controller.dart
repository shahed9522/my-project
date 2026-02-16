import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_project/app/core/storage/app_storage_keys.dart';
import 'package:my_project/app/core/storage/app_storage_provider.dart';
import 'package:my_project/app/core/values/app_strings.dart';
import 'package:my_project/app/features/login/presentation/ui/login_ui_state.dart';

class LoginController extends Notifier<LoginUiState> {
  @override
  LoginUiState build() {
    return const LoginUiState.defaultObject();
  }

  void updateEmail({required String value}) {
    if (value == state.email) {
      return;
    }
    state = state.copyWith(email: value);
  }

  void updatePassword({required String value}) {
    if (value == state.password) {
      return;
    }
    state = state.copyWith(password: value);
  }

  Future<void> login({
    required void Function() onSuccess,
    required void Function(String message) onError,
  }) async {
    if (state.email != AppStrings.email || state.password != AppStrings.password) {
      onError(AppStrings.error);
      return;
    }

    final appStorage = ref.read(appStorageProvider);
    await appStorage.write(key: AppStorgeKeys.isLoggedIn, value: true);
    onSuccess();
  }
}
