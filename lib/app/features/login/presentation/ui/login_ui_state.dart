import 'package:flutter/foundation.dart' show immutable;
import 'package:my_project/app/core/values/constant/app_constant.dart';

@immutable
class LoginUiState {
  final String email;
  final String password;

  const LoginUiState({required this.email, required this.password});

  const LoginUiState.defaultObject()
    : this(email: AppConstant.emptyString, password: AppConstant.emptyString);

  LoginUiState copyWith({String? username, String? email, String? password}) =>
      LoginUiState(email: email ?? this.email, password: password ?? this.password);
}
